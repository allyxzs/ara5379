# Command-line demo for ARA 5379 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5379"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5379.summary(lang)
puts Ara5379.privacy_note(lang)
puts
puts "== Ideas =="
Ara5379::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5379.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5379.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5379.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5379::Task.new("venue", true), Ara5379::Task.new("cake")]
guests = [Ara5379::Guest.new("Ana", 1, true), Ara5379::Guest.new("Bob", 1)]
moments = [Ara5379::Moment.new("19:00", "arrival"), Ara5379::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5379.tasks_done(tasks)}/#{tasks.size} (#{Ara5379.progress(Ara5379.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5379.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5379.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5379.budget_share(195.5, guests.size)}"
puts Ara5379.retrospective(moments, lang)
puts Ara5379.welcome("Allyson", lang)
