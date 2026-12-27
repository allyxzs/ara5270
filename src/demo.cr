# Command-line demo for ARA 5270 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5270"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5270.summary(lang)
puts Ara5270.privacy_note(lang)
puts
puts "== Ideas =="
Ara5270::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5270.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5270.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5270.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5270::Task.new("venue", true), Ara5270::Task.new("cake")]
guests = [Ara5270::Guest.new("Ana", 1, true), Ara5270::Guest.new("Bob", 1)]
moments = [Ara5270::Moment.new("19:00", "arrival"), Ara5270::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5270.tasks_done(tasks)}/#{tasks.size} (#{Ara5270.progress(Ara5270.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5270.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5270.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5270.budget_share(195.5, guests.size)}"
puts Ara5270.retrospective(moments, lang)
puts Ara5270.welcome("Allyson", lang)
