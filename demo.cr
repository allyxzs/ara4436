# Command-line demo for ARA 4436 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4436"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4436.summary(lang)
puts Ara4436.privacy_note(lang)
puts
puts "== Ideas =="
Ara4436::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4436.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4436.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4436.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4436::Task.new("venue", true), Ara4436::Task.new("cake")]
guests = [Ara4436::Guest.new("Ana", 1, true), Ara4436::Guest.new("Bob", 1)]
moments = [Ara4436::Moment.new("19:00", "arrival"), Ara4436::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4436.tasks_done(tasks)}/#{tasks.size} (#{Ara4436.progress(Ara4436.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4436.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4436.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4436.budget_share(195.5, guests.size)}"
puts Ara4436.retrospective(moments, lang)
puts Ara4436.welcome("Allyson", lang)
