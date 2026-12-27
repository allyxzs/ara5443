# Command-line demo for ARA 5443 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5443"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5443.summary(lang)
puts Ara5443.privacy_note(lang)
puts
puts "== Ideas =="
Ara5443::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5443.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5443.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5443.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5443::Task.new("venue", true), Ara5443::Task.new("cake")]
guests = [Ara5443::Guest.new("Ana", 1, true), Ara5443::Guest.new("Bob", 1)]
moments = [Ara5443::Moment.new("19:00", "arrival"), Ara5443::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5443.tasks_done(tasks)}/#{tasks.size} (#{Ara5443.progress(Ara5443.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5443.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5443.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5443.budget_share(195.5, guests.size)}"
puts Ara5443.retrospective(moments, lang)
puts Ara5443.welcome("Allyson", lang)
