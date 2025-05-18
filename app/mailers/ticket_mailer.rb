class TicketMailer < ApplicationMailer
  def ticket_purchased(user, ticket_count)
    @user = user
    @ticket_count = ticket_count
    mail(
      to: @user.email,
      subject: t('activerecord.attributes.purchased_ticket.mailer.ticket_purchased_subject', locale: params[:locale])
    )
  end

  def enterprise_apply(user)
    @user = user
    mail(
      to: @user.email, 
      cc: t('activerecord.attributes.purchased_ticket.mailer.cc', locale: params[:locale]),
      subject: t('activerecord.attributes.purchased_ticket.mailer.enterprise_apply_subject', locale: params[:locale])
    )
  end
end
