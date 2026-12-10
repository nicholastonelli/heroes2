class UserMessagesController < ApplicationController
  def new
    @users = User.where.not(id: Current.user.id).order(:email_address)
    @recipient_id = params[:recipient_id]
  end

  def create
    subject = params[:subject].to_s.strip
    body = params[:body].to_s.strip

    if subject.blank? || body.blank?
      redirect_to new_user_message_path(recipient_id: params[:recipient_id]), alert: "Subject and message body are required."
      return
    end

    if params[:recipient_id] == "all_players"
      unless Current.user.dm?
        redirect_to new_user_message_path, alert: "Only Dungeon Masters can email all players at once."
        return
      end

      players = User.where(role: "player").where.not(id: Current.user.id)
      if players.empty?
        redirect_to new_user_message_path, alert: "There are no player accounts to email yet."
        return
      end

      players.each do |player|
        UserMailer.campaign_message(
          sender: Current.user,
          recipient: player,
          subject: subject,
          body: body
        ).deliver_now
      end

      redirect_to root_path, notice: "Campaign email sent to all #{players.count} players!"
    else
      recipient = User.find(params[:recipient_id])
      UserMailer.campaign_message(
        sender: Current.user,
        recipient: recipient,
        subject: subject,
        body: body
      ).deliver_now

      redirect_to root_path, notice: "Email sent to #{recipient.email_address}!"
    end
  end
end
