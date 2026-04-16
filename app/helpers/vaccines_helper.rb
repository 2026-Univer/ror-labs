module VaccinesHelper
  def form_field(form, field, type: :text_field, **options)
    object = form.object
    errors = object.errors[field]
    invalid = errors.any?

    tag.div(class: "mb-3") do
      form.label(field, class: "form-label") +
        form.send(type, field, class: "form-control #{"is-invalid" if invalid}", **options) +
        (tag.div(errors.first, class: "invalid-feedback", style: "display: block") if invalid).to_s
    end
  end
end