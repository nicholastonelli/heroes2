class CharacterAsset < ApplicationRecord
  belongs_to :character
  belongs_to :vehicle, optional: true

  scope :unassigned_to_vehicle, -> { where(vehicle_id: nil) }
  scope :loaded_on_vehicle, -> { where.not(vehicle_id: nil) }

  def total_weight_lbs
    quantity.to_i * unit_weight_lbs.to_f
  end

  def total_weight_tons
    total_weight_lbs / 2000.0
  end

  def total_value_gp
    quantity.to_i * unit_value.to_f
  end

  CATEGORIES = [
    "Treasury & Banking",
    "Real Estate & Strongholds",
    "Livestock & Mounts",
    "Vehicles & Wagons",
    "Trade Goods",
    "Other"
  ].freeze

  SRD_CATALOG = [
    # Treasury & Banking (Stored wealth — 0 lbs carried or stowed)
    { name: "Vault Reserve — Gold Pieces (gp)", category: "Treasury & Banking", unit_value: 1.0, unit_weight_lbs: 0.0, notes: "Stored in bank, guild vault, or stronghold treasury (0 lbs carried)" },
    { name: "Vault Reserve — Platinum Pieces (pp)", category: "Treasury & Banking", unit_value: 10.0, unit_weight_lbs: 0.0, notes: "10 gp each — Stored in bank or stronghold treasury (0 lbs carried)" },
    { name: "Bank Letter of Credit", category: "Treasury & Banking", unit_value: 100.0, unit_weight_lbs: 0.0, notes: "Redeemable bearer note issued by a merchant house or temple bank" },
    { name: "Gemstone Reserve (100 gp)", category: "Treasury & Banking", unit_value: 100.0, unit_weight_lbs: 0.0, notes: "Stored high-value gems (amber, amethyst, garnet, jade, pearl)" },
    { name: "Gemstone Reserve (500 gp)", category: "Treasury & Banking", unit_value: 500.0, unit_weight_lbs: 0.0, notes: "Stored high-value gems (aquamarine, black pearl, topaz)" },
    { name: "Gemstone Reserve (1,000 gp)", category: "Treasury & Banking", unit_value: 1000.0, unit_weight_lbs: 0.0, notes: "Stored high-value gems (emerald, opal, sapphire)" },

    # Real Estate & Strongholds (DMG Table 3-27: Buildings, p. 101)
    { name: "Simple House", category: "Real Estate & Strongholds", unit_value: 1000.0, unit_weight_lbs: 0.0, notes: "1,000 gp (DMG p. 101) — One- to three-room wood/stone dwelling" },
    { name: "Grand House", category: "Real Estate & Strongholds", unit_value: 5000.0, unit_weight_lbs: 0.0, notes: "5,000 gp (DMG p. 101) — Four- to ten-room multi-story town or country home" },
    { name: "Tower", category: "Real Estate & Strongholds", unit_value: 50000.0, unit_weight_lbs: 0.0, notes: "50,000 gp (DMG p. 101) — Three-story round or square fortified stone tower" },
    { name: "Moat with Bridge", category: "Real Estate & Strongholds", unit_value: 50000.0, unit_weight_lbs: 0.0, notes: "50,000 gp (DMG p. 101) — Defensive water/dry ditch and drawbridge addition" },
    { name: "Mansion", category: "Real Estate & Strongholds", unit_value: 100000.0, unit_weight_lbs: 0.0, notes: "100,000 gp (DMG p. 101) — Ten- to twenty-room estate with servants' quarters" },
    { name: "Keep", category: "Real Estate & Strongholds", unit_value: 150000.0, unit_weight_lbs: 0.0, notes: "150,000 gp (DMG p. 101) — Fortified central stone residence and barracks" },
    { name: "Castle", category: "Real Estate & Strongholds", unit_value: 500000.0, unit_weight_lbs: 0.0, notes: "500,000 gp (DMG p. 101) — Keep surrounded by stone curtain walls and four towers" },
    { name: "Huge Castle", category: "Real Estate & Strongholds", unit_value: 1000000.0, unit_weight_lbs: 0.0, notes: "1,000,000 gp (DMG p. 101) — Sprawling fortress complex with inner/outer baileys" },

    # Livestock & Mounts (Estimated average live weight for vessel cargo holds)
    { name: "Chicken", category: "Livestock & Mounts", unit_value: 0.02, unit_weight_lbs: 5.0, notes: "2 cp (PHB Trade Goods)" },
    { name: "Goat", category: "Livestock & Mounts", unit_value: 1.0, unit_weight_lbs: 80.0, notes: "1 gp" },
    { name: "Sheep", category: "Livestock & Mounts", unit_value: 2.0, unit_weight_lbs: 120.0, notes: "2 gp" },
    { name: "Pig", category: "Livestock & Mounts", unit_value: 3.0, unit_weight_lbs: 200.0, notes: "3 gp" },
    { name: "Donkey or Mule", category: "Livestock & Mounts", unit_value: 8.0, unit_weight_lbs: 600.0, notes: "8 gp — Carries up to 230 lbs (light) / 690 lbs (heavy)" },
    { name: "Cow", category: "Livestock & Mounts", unit_value: 10.0, unit_weight_lbs: 1000.0, notes: "10 gp" },
    { name: "Ox", category: "Livestock & Mounts", unit_value: 15.0, unit_weight_lbs: 1400.0, notes: "15 gp — Draft animal" },
    { name: "Guard Dog", category: "Livestock & Mounts", unit_value: 25.0, unit_weight_lbs: 75.0, notes: "25 gp" },
    { name: "Riding Dog", category: "Livestock & Mounts", unit_value: 150.0, unit_weight_lbs: 100.0, notes: "150 gp — Suitable for Small riders" },
    { name: "Light Horse", category: "Livestock & Mounts", unit_value: 75.0, unit_weight_lbs: 900.0, notes: "75 gp — Speed 60 ft." },
    { name: "Light Warhorse", category: "Livestock & Mounts", unit_value: 150.0, unit_weight_lbs: 1000.0, notes: "150 gp — Combat-trained, Speed 60 ft." },
    { name: "Heavy Horse", category: "Livestock & Mounts", unit_value: 200.0, unit_weight_lbs: 1200.0, notes: "200 gp — Speed 50 ft." },
    { name: "Heavy Warhorse", category: "Livestock & Mounts", unit_value: 400.0, unit_weight_lbs: 1300.0, notes: "400 gp — Combat-trained, Speed 50 ft." },

    # Vehicles & Wagons
    { name: "Cart", category: "Vehicles & Wagons", unit_value: 15.0, unit_weight_lbs: 200.0, notes: "15 gp — Two-wheeled vehicle, holds up to 1/2 ton" },
    { name: "Wagon", category: "Vehicles & Wagons", unit_value: 35.0, unit_weight_lbs: 400.0, notes: "35 gp — Four-wheeled open vehicle, holds up to 2 tons" },
    { name: "Sled", category: "Vehicles & Wagons", unit_value: 20.0, unit_weight_lbs: 300.0, notes: "20 gp — Holds up to 1 ton on snow/ice" },
    { name: "Carriage", category: "Vehicles & Wagons", unit_value: 100.0, unit_weight_lbs: 600.0, notes: "100 gp — Enclosed passenger transport" },
    { name: "Rowboat", category: "Vehicles & Wagons", unit_value: 50.0, unit_weight_lbs: 100.0, notes: "50 gp — Holds 2–3 Medium passengers" },
    { name: "Keelboat", category: "Vehicles & Wagons", unit_value: 3000.0, unit_weight_lbs: 0.0, notes: "3,000 gp — 50–75 ft. river/coastal vessel" },
    { name: "Longship", category: "Vehicles & Wagons", unit_value: 10000.0, unit_weight_lbs: 0.0, notes: "10,000 gp — 75 ft. oared and sailed vessel" },
    { name: "Sailing Ship", category: "Vehicles & Wagons", unit_value: 10000.0, unit_weight_lbs: 0.0, notes: "10,000 gp — Seagoing merchant vessel" },

    # Trade Goods (D&D 3.5e PHB Table 7-4)
    { name: "Wheat (1 lb.)", category: "Trade Goods", unit_value: 0.01, unit_weight_lbs: 1.0, notes: "1 cp per pound" },
    { name: "Flour (1 lb.)", category: "Trade Goods", unit_value: 0.02, unit_weight_lbs: 1.0, notes: "2 cp per pound" },
    { name: "Iron (1 lb.)", category: "Trade Goods", unit_value: 0.10, unit_weight_lbs: 1.0, notes: "1 sp per pound" },
    { name: "Canvas (1 sq. yd.)", category: "Trade Goods", unit_value: 0.10, unit_weight_lbs: 1.0, notes: "1 sp per square yard" },
    { name: "Copper (1 lb.)", category: "Trade Goods", unit_value: 0.50, unit_weight_lbs: 1.0, notes: "5 sp per pound" },
    { name: "Cotton Cloth (1 sq. yd.)", category: "Trade Goods", unit_value: 0.50, unit_weight_lbs: 0.5, notes: "5 sp per square yard" },
    { name: "Ginger (1 lb.)", category: "Trade Goods", unit_value: 2.0, unit_weight_lbs: 1.0, notes: "2 gp per pound" },
    { name: "Pepper (1 lb.)", category: "Trade Goods", unit_value: 2.0, unit_weight_lbs: 1.0, notes: "2 gp per pound" },
    { name: "Linen (1 sq. yd.)", category: "Trade Goods", unit_value: 4.0, unit_weight_lbs: 0.5, notes: "4 gp per square yard" },
    { name: "Salt (1 lb.)", category: "Trade Goods", unit_value: 5.0, unit_weight_lbs: 1.0, notes: "5 gp per pound" },
    { name: "Silver (1 lb.)", category: "Trade Goods", unit_value: 5.0, unit_weight_lbs: 1.0, notes: "5 gp per pound" },
    { name: "Silk (1 sq. yd.)", category: "Trade Goods", unit_value: 10.0, unit_weight_lbs: 0.25, notes: "10 gp per square yard" },
    { name: "Cinnamon (1 lb.)", category: "Trade Goods", unit_value: 2.0, unit_weight_lbs: 1.0, notes: "2 gp per pound" },
    { name: "Cloves (1 lb.)", category: "Trade Goods", unit_value: 15.0, unit_weight_lbs: 1.0, notes: "15 gp per pound" },
    { name: "Saffron (1 lb.)", category: "Trade Goods", unit_value: 15.0, unit_weight_lbs: 1.0, notes: "15 gp per pound" },
    { name: "Gold (1 lb.)", category: "Trade Goods", unit_value: 50.0, unit_weight_lbs: 1.0, notes: "50 gp per pound" }
  ].freeze

  validates :name, presence: true
  validates :category, inclusion: { in: CATEGORIES }
  validates :quantity, numericality: { only_integer: true, greater_than: 0 }
  validates :unit_value, numericality: { greater_than_or_equal_to: 0 }

  def refresh_assets_streams
    assets = @character.character_assets.reload
    treasury_gp        = assets.select { |a| a.category == "Treasury & Banking" }.sum { |a| a.quantity.to_i * a.unit_value.to_f }
    property_assets_gp = assets.reject { |a| a.category == "Treasury & Banking" }.sum { |a| a.quantity.to_i * a.unit_value.to_f }
    total_assets_gp    = treasury_gp + property_assets_gp
    purse_gp           = @character.gold.to_f
    carried_coin_lbs   = @character.respond_to?(:carried_coin_weight_lbs) ? @character.carried_coin_weight_lbs : (purse_gp / 50.0)
    gear_net_worth_gp  = @character.character_items.includes(:item, :special_abilities).sum(&:total_cost).to_f
    total_net_worth_gp = gear_net_worth_gp + purse_gp + total_assets_gp

    formatted_assets_gp = helpers.number_with_precision(total_assets_gp, precision: 2, strip_insignificant_zeros: true, delimiter: ",")

    [
      turbo_stream.update(
        "property_assets_header_summary",
        helpers.safe_join([
          "Property & Assets (#{assets.size}) ",
          helpers.content_tag(:span, "— #{formatted_assets_gp} gp", class: "ml-2 font-mono text-xs font-normal normal-case tracking-normal text-amber-300")
        ])
      ),
      turbo_stream.update(
        "wealth_breakdown_bar",
        partial: "characters/wealth_breakdown",
        locals: {
          purse_gp: purse_gp,
          carried_coin_lbs: carried_coin_lbs,
          treasury_gp: treasury_gp,
          gear_net_worth_gp: gear_net_worth_gp,
          property_assets_gp: property_assets_gp,
          total_net_worth_gp: total_net_worth_gp
        }
      ),
      turbo_stream.update(
        "property_assets_body",
        partial: "characters/property_assets",
        locals: { character: @character }
      )
    ]
  end
end
