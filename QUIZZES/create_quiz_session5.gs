/**
 * Creates the Google Form quiz "From DNA to Protein — Review Quiz" (Session 5).
 * Shown at the start of Session 6.
 * Paste into https://script.google.com (New project), then Run > createQuiz.
 * The form URLs are printed in the Execution log.
 */
function createQuiz() {
  const form = FormApp.create('From DNA to Protein — Review Quiz')
    .setDescription('Session 5 review. 10 questions, one correct answer each.')
    .setIsQuiz(true)
    .setCollectEmail(false)
    .setShuffleQuestions(false);

  const questions = [
    {
      q: 'What does the central dogma of molecular biology describe?',
      options: [
        'How one cell divides into two identical daughter cells during growth',
        'The flow of genetic information from DNA to RNA to protein',
        'How proteins are copied into new DNA',
        'The order of the bases in the human genome'
      ],
      correct: 1,
      feedback: 'Genetic information flows from DNA to RNA (transcription) and from RNA to protein (translation).'
    },
    {
      q: 'Which base is found in RNA but not in DNA?',
      options: [
        'Thymine (T)',
        'Adenine (A)',
        'Uracil (U)',
        'Guanine (G)'
      ],
      correct: 2,
      feedback: 'RNA has uracil instead of thymine. Uracil pairs with adenine.'
    },
    {
      q: 'In a eukaryotic cell, where does transcription take place?',
      options: [
        'In the nucleus',
        'On the ribosomes in the cytoplasm',
        'In the cell membrane',
        'Outside the cell'
      ],
      correct: 0,
      feedback: 'DNA stays in the nucleus, so the gene is copied into mRNA there. Translation happens on the ribosomes.'
    },
    {
      q: 'Which enzyme builds the mRNA copy of a gene?',
      options: [
        'DNA ligase',
        'Reverse transcriptase',
        'The ribosome',
        'RNA polymerase'
      ],
      correct: 3,
      feedback: 'RNA polymerase binds to the promoter, opens the DNA and builds the mRNA.'
    },
    {
      q: 'What happens during splicing?',
      options: [
        'The exons are removed and the introns are joined together again',
        'Introns are removed and exons are joined together',
        'The mRNA is copied back into DNA',
        'Amino acids are joined into a chain'
      ],
      correct: 1,
      feedback: 'Introns are cut out; exons are joined to make the mature mRNA. EXons are EXpressed.'
    },
    {
      q: 'What is a codon?',
      options: [
        'A single base of the mRNA, which is read by the ribosome on its own',
        'A whole gene',
        'Three bases of the mRNA that mean one amino acid or stop',
        'The enzyme that reads the mRNA'
      ],
      correct: 2,
      feedback: 'The code is read in threes: 4 x 4 x 4 = 64 possible codons, enough for 20 amino acids.'
    },
    {
      q: 'Which codon starts translation?',
      options: [
        'AUG',
        'UAA',
        'UGA',
        'UAG'
      ],
      correct: 0,
      feedback: 'AUG is the start codon and codes for methionine. UAA, UAG and UGA are stop codons.'
    },
    {
      q: 'What is the job of a transfer RNA (tRNA)?',
      options: [
        'It carries the gene from the nucleus to the cytoplasm',
        'It cuts the introns out of the mRNA',
        'It builds the ribosome',
        'It brings an amino acid that matches a codon'
      ],
      correct: 3,
      feedback: 'Each tRNA has an anticodon that pairs with a codon of the mRNA, and carries the matching amino acid.'
    },
    {
      q: 'In sickle-cell disease, one codon changes from GAG to GUG. What is the result?',
      options: [
        'The protein becomes much longer',
        'Valine replaces glutamic acid in the protein',
        'Nothing changes, because both codons mean the same amino acid',
        'Translation stops at that codon'
      ],
      correct: 1,
      feedback: 'GAG means glutamic acid (Glu), GUG means valine (Val). One different amino acid changes the shape of haemoglobin.'
    },
    {
      q: 'Why does an mRNA vaccine not change our DNA?',
      options: [
        'Because the mRNA is turned into DNA, but only in the muscle cells of the arm where it is injected',
        'Because our ribosomes cannot read it',
        'Because the mRNA does not enter the nucleus and is broken down after a few days',
        'Because it contains thymine instead of uracil'
      ],
      correct: 2,
      feedback: 'The mRNA is read by ribosomes in the cytoplasm and is then broken down; it never enters the nucleus.'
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
