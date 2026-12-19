/// A literary term with a short definition and an example.
class Term {
  const Term(this.word, this.meaning, this.example, this.topic);

  final String word;
  final String meaning;
  final String example;
  final String topic;
}

const List<Term> terms = [
  Term(
    'Metaphor',
    'Saying one thing is another to show a likeness, without "like" or "as".',
    'Time is a thief.',
    'Figures of speech',
  ),
  Term(
    'Simile',
    'A comparison that uses "like" or "as".',
    'Her smile was like sunrise.',
    'Figures of speech',
  ),
  Term(
    'Personification',
    'Giving human qualities to an object, animal or idea.',
    'The wind whispered through the trees.',
    'Figures of speech',
  ),
  Term(
    'Hyperbole',
    'Deliberate exaggeration for effect.',
    'I have told you a million times.',
    'Figures of speech',
  ),
  Term(
    'Oxymoron',
    'Two opposite words put side by side.',
    'A deafening silence.',
    'Figures of speech',
  ),
  Term(
    'Alliteration',
    'Repeating the same first consonant sound in nearby words.',
    'Big bold bright balloons.',
    'Sound',
  ),
  Term(
    'Assonance',
    'Repeating vowel sounds in nearby words.',
    'The light of the fire is a sight.',
    'Sound',
  ),
  Term(
    'Onomatopoeia',
    'A word that imitates the sound it names.',
    'Buzz, crash, sizzle.',
    'Sound',
  ),
  Term(
    'Iambic pentameter',
    'A line of ten syllables in five unstressed-stressed pairs.',
    'da-DUM da-DUM da-DUM da-DUM da-DUM',
    'Poetry',
  ),
  Term(
    'Sonnet',
    'A fourteen-line poem with a fixed rhyme scheme.',
    'Petrarchan and Shakespearean sonnets.',
    'Poetry',
  ),
  Term(
    'Free verse',
    'Poetry with no regular rhyme or metre.',
    'Much modern poetry.',
    'Poetry',
  ),
  Term(
    'Enjambment',
    'A sentence that runs on past the end of a line of poetry.',
    'A thought that continues into the next line.',
    'Poetry',
  ),
  Term(
    'Stanza',
    'A group of lines in a poem, like a paragraph in prose.',
    'A four-line stanza is a quatrain.',
    'Poetry',
  ),
  Term(
    'Elegy',
    'A poem of mourning for someone who has died.',
    'A lament for a lost friend.',
    'Poetry',
  ),
  Term(
    'Protagonist',
    'The main character of a story.',
    'The hero whose journey we follow.',
    'Story',
  ),
  Term(
    'Antagonist',
    'The character or force working against the protagonist.',
    'The rival who blocks the hero.',
    'Story',
  ),
  Term(
    'Foreshadowing',
    'Hints early in a story about what will happen later.',
    'A storm gathering before a tragedy.',
    'Story',
  ),
  Term(
    'Flashback',
    'A scene that goes back to an earlier time.',
    'A character remembers their childhood.',
    'Story',
  ),
  Term(
    'Climax',
    'The turning point where tension is highest.',
    'The final confrontation.',
    'Story',
  ),
  Term(
    'Denouement',
    'The ending, where loose threads are tied up.',
    'The calm after the climax.',
    'Story',
  ),
  Term(
    'Point of view',
    'Who tells the story: first, second or third person.',
    '"I" is first person.',
    'Story',
  ),
  Term(
    'Unreliable narrator',
    'A narrator whose account cannot be fully trusted.',
    'A storyteller who hides the truth.',
    'Story',
  ),
  Term(
    'Stream of consciousness',
    'Writing that follows the flow of a character\'s thoughts.',
    'Long, unpunctuated inner thoughts.',
    'Story',
  ),
  Term(
    'Irony',
    'A gap between what is said or expected and what is true.',
    'A fire station burns down.',
    'Meaning',
  ),
  Term(
    'Dramatic irony',
    'The audience knows something a character does not.',
    'We know the poison is in the cup.',
    'Meaning',
  ),
  Term(
    'Symbol',
    'An object or image that stands for a bigger idea.',
    'A dove for peace.',
    'Meaning',
  ),
  Term(
    'Allegory',
    'A story whose characters and events stand for ideas.',
    'An animal farm standing for a political system.',
    'Meaning',
  ),
  Term(
    'Theme',
    'The central idea a work explores.',
    'Love, power, loss, identity.',
    'Meaning',
  ),
  Term(
    'Tone',
    'The writer\'s attitude toward the subject.',
    'Bitter, playful, solemn.',
    'Meaning',
  ),
  Term(
    'Allusion',
    'A brief reference to a well-known person, place, event or text.',
    'Calling a strong man a Hercules.',
    'Meaning',
  ),
  Term(
    'Tragedy',
    'A drama in which the hero falls, often through a flaw.',
    'A king destroyed by his ambition.',
    'Drama',
  ),
  Term(
    'Tragic flaw',
    'The weakness that leads a tragic hero to ruin (hamartia).',
    'Pride, jealousy, indecision.',
    'Drama',
  ),
  Term(
    'Soliloquy',
    'A character speaks their thoughts aloud, alone on stage.',
    'A hero debating a hard choice.',
    'Drama',
  ),
  Term(
    'Aside',
    'A short remark to the audience that other characters do not hear.',
    'A whispered comment to the audience.',
    'Drama',
  ),
  Term(
    'Catharsis',
    'The release of emotion the audience feels at the end of a tragedy.',
    'Pity and fear, then relief.',
    'Drama',
  ),
];

/// All topics in the order they first appear.
List<String> get topics => terms.map((t) => t.topic).toSet().toList();
