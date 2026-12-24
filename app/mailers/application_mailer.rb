class ApplicationMailer < Mail::Notify::Mailer

  default from: ENV["MAILER_FROM"] || "no-reply@kavs.dcms.gov.uk",
          reply_to: "kingsaward@dcms.gov.uk"

  # mail-notify 2 renders the body without these headers, which loses Devise's scoped
  # template_path, and then blanks the message body that letter_opener shows.
  def view_mail(template_id, headers)
    mail(headers).tap do |message|
      message.template_id = template_id
      message.personalisation = { subject: message.subject, body: message.body.raw_source }
    end
  end

  def subject_with_env_prefix(subject_str)
    if ::ServerEnvironment.local_or_dev_or_staging_server?
      "#{::ServerEnvironment.env_prefix_in_mailers} #{subject_str}"
    else
      subject_str
    end
  end
end
