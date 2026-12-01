/**
 * Creates the Google Form quiz "DNA Extraction — Review Quiz" (Session 4).
 * Shown at the start of Session 5.
 * Paste into https://script.google.com (New project), then Run > createQuiz.
 * The form URLs are printed in the Execution log.
 */
function createQuiz() {
  const form = FormApp.create('DNA Extraction — Review Quiz')
    .setDescription('Session 4 review. 10 questions, one correct answer each.')
    .setIsQuiz(true)
    .setCollectEmail(false)
    .setShuffleQuestions(false);

  const questions = [
    {
      q: 'Why do we grind the fruit at the start of a DNA extraction?',
      options: [
        'To break the cell walls and open up the tissue',
        'To cut the long DNA molecules into separate single genes',
        'To remove the water from the fruit',
        'To warm the sample before adding ethanol'
      ],
      correct: 0,
      feedback: 'Grinding breaks the tough plant cell walls; the soap can then reach the membranes.'
    },
    {
      q: 'What is the job of the washing-up liquid (soap)?',
      options: [
        'It makes the DNA glow so that we can see it under blue light',
        'It dissolves the membranes, which are made of fats',
        'It copies the DNA so that there is more of it',
        'It filters out the solid pieces'
      ],
      correct: 1,
      feedback: 'Cell and nuclear membranes are made of phospholipids (fats), which soap dissolves.'
    },
    {
      q: 'Why is salt added to the extraction solution?',
      options: [
        'It breaks the tough cell walls, in the same way that grinding does',
        'It stops the ethanol from catching fire',
        'It helps remove proteins and lets DNA strands clump',
        'It turns the DNA from white to a bright colour'
      ],
      correct: 2,
      feedback: 'Salt pulls proteins away and neutralises the negative charges of DNA, so the strands can come together.'
    },
    {
      q: 'What is the liquid that passes through the filter called?',
      options: [
        'Residue',
        'Precipitate',
        'Solvent',
        'Filtrate'
      ],
      correct: 3,
      feedback: 'The filtrate passes through; the solids left in the filter are the residue.'
    },
    {
      q: 'Why do we use ice-cold ethanol?',
      options: [
        'DNA does not dissolve in it, so it comes out of solution',
        'DNA dissolves in it much better than in water',
        'It breaks open the membranes much more strongly than soap does',
        'It makes a single double helix big enough to see'
      ],
      correct: 0,
      feedback: 'Ethanol makes DNA precipitate; the cold helps to give more and longer visible strands.'
    },
    {
      q: 'What are the white, cloudy strands that you see in the tube?',
      options: [
        'One single molecule of DNA',
        'Millions of DNA molecules clumped together',
        'Crystals of the cooking salt',
        'Small broken pieces of the plant cell wall that passed through'
      ],
      correct: 1,
      feedback: 'One double helix is only 2 nm wide: far too thin to see.'
    },
    {
      q: 'In the banana and strawberry experiment, what is the independent variable?',
      options: [
        'The amount of DNA that we see',
        'The volume of ethanol',
        'The type of fruit',
        'The waiting time'
      ],
      correct: 2,
      feedback: 'The independent variable is the one we change on purpose: the type of fruit.'
    },
    {
      q: 'Which fruit usually gives more DNA from the same mass, and why?',
      options: [
        'Banana: it has 8 copies of each chromosome',
        'Banana: its cells have no cell wall',
        'Strawberry: only strawberry DNA dissolves easily in cold ethanol',
        'Strawberry: it has 8 copies of each chromosome'
      ],
      correct: 3,
      feedback: 'Strawberries are octoploid (8 copies), bananas triploid (3). Strawberries are also soft and easy to break.'
    },
    {
      q: 'Which sentence is written like a step of a protocol?',
      options: [
        'Filter the mixture through a coffee filter.',
        'The mixture was being filtered by us for a few minutes.',
        'You might want to filter the mixture.',
        'Filtering is something people often do.'
      ],
      correct: 0,
      feedback: 'Protocols use the imperative: start with the verb.'
    },
    {
      q: 'Why should you mix the fruit and the solution gently?',
      options: [
        'Fast mixing makes the salt disappear',
        'Strong shaking breaks the long DNA molecules and makes foam',
        'Gentle mixing keeps all the cell walls and membranes completely whole',
        'Strong shaking turns DNA into RNA'
      ],
      correct: 1,
      feedback: 'Long DNA molecules break easily, and foam makes the DNA harder to see.'
    }
  ];

  questions.forEach(function (item) {
    const mc = form.addMultipleChoiceItem()
      .setTitle(item.q)
      .setPoints(1)
      .setRequired(true);
    mc.setChoices(item.options.map(function (text, i) {
      return mc.createChoice(text, i === item.correct);
    }));
    const fb = FormApp.createFeedback().setText(item.feedback).build();
    mc.setFeedbackForCorrect(fb);
    mc.setFeedbackForIncorrect(fb);
  });

  Logger.log('Edit URL:      ' + form.getEditUrl());
  Logger.log('Student URL:   ' + form.getPublishedUrl());
  Logger.log('Short URL:     ' + form.shortenFormUrl(form.getPublishedUrl()));
}
