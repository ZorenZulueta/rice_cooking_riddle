import '../models/rice_variety.dart';

final List<RiceVariety> riceVarieties = [
  RiceVariety(
    name: 'Basmati',
    description: 'Long, slender aromatic rice.',
    waterRatio: '1 : 1.5',
    cookTime: '12 – 18 minutes',
    soaking: '30 minutes recommended',
    method: 'Stovetop / Rice Cooker',
    tips: ['Rinse well', 'Soak for fluffy grains'],
    imagePath: 'assets/images/basmati.png',
  ),

  RiceVariety(
    name: 'Jasmine',
    description: 'Fragrant Thai rice.',
    waterRatio: '1 : 1.25 – 1.5',
    cookTime: '12 – 15 minutes',
    soaking: 'Optional',
    method: 'Stovetop / Rice Cooker',
    tips: ['Do not over-rinse'],
    imagePath: 'assets/images/jasmine.png',
  ),

  // ---------------------------
  // 9 NEW RICE VARIETIES BELOW
  // ---------------------------

  RiceVariety(
    name: 'Malagkit (Glutinous Rice)',
    description:
    'Filipino sticky rice used for kakanin, suman, and bibingka. Very sticky and soft when cooked.',
    waterRatio: 'Steamed (no fixed ratio)',
    cookTime: '20 – 25 minutes',
    soaking: '4–6 hours recommended',
    method: 'Steam only (not boiled)',
    tips: ['Use banana leaf for traditional steaming', 'Do not rinse too much'],
    imagePath: 'assets/images/malagkit.png',
  ),

  RiceVariety(
    name: 'Dinorado',
    description:
    'Premium Filipino rice known for its soft, slightly sticky, and fragrant texture when cooked.',
    waterRatio: '1 : 1.5',
    cookTime: '12 – 15 minutes',
    soaking: 'Optional',
    method: 'Rice Cooker / Stovetop',
    tips: ['Perfect for daily meals', 'Naturally aromatic'],
    imagePath: 'assets/images/dinorado.png',
  ),

  RiceVariety(
    name: 'Sinandomeng',
    description:
    'Popular everyday Filipino rice that is soft, fluffy, and easy to cook.',
    waterRatio: '1 : 1.5 – 1.75',
    cookTime: '12 – 15 minutes',
    soaking: 'Not required',
    method: 'Rice Cooker',
    tips: ['Avoid too much rinsing', 'Best for daily viands'],
    imagePath: 'assets/images/sinandomeng.png',
  ),

  RiceVariety(
    name: 'Black Rice',
    description:
    'Nutritious dark-purple rice rich in antioxidants with a slightly nutty flavor.',
    waterRatio: '1 : 2',
    cookTime: '30 – 35 minutes',
    soaking: '1 hour recommended',
    method: 'Rice Cooker / Stovetop',
    tips: ['Soaking helps reduce cook time'],
    imagePath: 'assets/images/black_rice.png',
  ),

  RiceVariety(
    name: 'Brown Rice',
    description:
    'Whole-grain rice with bran layer intact. Nutty, chewy, and healthy.',
    waterRatio: '1 : 2.25',
    cookTime: '35 – 45 minutes',
    soaking: '30 minutes recommended',
    method: 'Rice Cooker / Stovetop',
    tips: ['Needs more water due to bran layer'],
    imagePath: 'assets/images/brown_rice.png',
  ),

  RiceVariety(
    name: 'Arborio',
    description:
    'Starchy Italian short-grain rice used for creamy risotto dishes.',
    waterRatio: 'Add broth gradually',
    cookTime: '18 – 22 minutes',
    soaking: 'Not required',
    method: 'Stovetop (Risotto Style)',
    tips: ['Do not rinse', 'Starch creates creaminess'],
    imagePath: 'assets/images/arborio.png',
  ),

  RiceVariety(
    name: 'Valencia',
    description:
    'Spanish rice variety perfect for paella due to its excellent absorption.',
    waterRatio: '1 : 2.5',
    cookTime: '18 – 22 minutes',
    soaking: 'Not required',
    method: 'Paella Pan / Stovetop',
    tips: ['Avoid over-stirring', 'Absorbs lots of flavor'],
    imagePath: 'assets/images/valencia.png',
  ),

  RiceVariety(
    name: 'Wild Rice',
    description:
    'Long dark grains with a chewy texture. Technically a grass seed.',
    waterRatio: '1 : 3',
    cookTime: '40 – 60 minutes',
    soaking: '1 hour optional',
    method: 'Boil + Drain',
    tips: ['Cook until grains split open'],
    imagePath: 'assets/images/wild_rice.png',
  ),
];


