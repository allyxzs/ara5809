# Command-line demo for ARA 5809 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5809"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5809.summary(lang)
puts Ara5809::FUNC[lang]
puts Ara5809.privacy_note(lang)
puts
puts "== Ideas =="
Ara5809::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5809.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Sky notes =="
Ara5809.sky_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Moon illumination at 7.4 days: #{Ara5809.moon_illumination(7.4)}%"
puts "Magnification 1200mm/25mm: #{Ara5809.magnification(1200.0, 25.0)}x"
puts "Exit pupil 200mm at 48x: #{Ara5809.exit_pupil(200.0, 48.0)}mm"
puts "Rule of 500 at 24mm: #{Ara5809.exposure_seconds(24.0)}s"
puts "Bortle 4: #{Ara5809.bortle_label(4, lang)}"
tasks = [Ara5809::Task.new("targets", true), Ara5809::Task.new("gear")]
records = [Ara5809::Record.new("Orion", 1, true), Ara5809::Record.new("Crux", 1)]
moments = [Ara5809::Moment.new("21:00", "start"), Ara5809::Moment.new("23:30", "milky way")]
puts "Tasks: #{Ara5809.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara5809.checked_count(records)}/#{records.size}"
puts Ara5809.retrospective(moments, lang)
