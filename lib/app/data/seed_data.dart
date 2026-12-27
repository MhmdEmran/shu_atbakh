// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'models/kitchen_models.dart';

/// Rich Arabic kitchen catalog, substitutions, pantry presets, and 26 everyday recipes.
class SeedData {
  SeedData._();

  /// 48 common kitchen ingredients across 7 categories.
  static const List<Ingredient> ingredients = <Ingredient>[
    // Basics (marked isBasic: true so missing them never penalizes match score)
    Ingredient(id: 'salt', nameAr: 'ملح', category: PantryCategory.spicesHerbs, isBasic: true),
    Ingredient(id: 'water', nameAr: 'ماء', category: PantryCategory.cannedSauces, isBasic: true),
    Ingredient(id: 'black_pepper', nameAr: 'فلفل أسود', category: PantryCategory.spicesHerbs, isBasic: true),
    Ingredient(id: 'vegetable_oil', nameAr: 'زيت نباتي', category: PantryCategory.cannedSauces, isBasic: true),

    // Vegetables (خضار)
    Ingredient(id: 'tomato', nameAr: 'بندورة', category: PantryCategory.vegetables, aliases: ['طماطم']),
    Ingredient(id: 'onion', nameAr: 'بصل', category: PantryCategory.vegetables),
    Ingredient(id: 'garlic', nameAr: 'ثوم', category: PantryCategory.vegetables),
    Ingredient(id: 'potato', nameAr: 'بطاطا', category: PantryCategory.vegetables, aliases: ['بطاطس']),
    Ingredient(id: 'eggplant', nameAr: 'باذنجان', category: PantryCategory.vegetables),
    Ingredient(id: 'cucumber', nameAr: 'خيار', category: PantryCategory.vegetables),
    Ingredient(id: 'lettuce', nameAr: 'خس', category: PantryCategory.vegetables),
    Ingredient(id: 'bell_pepper', nameAr: 'فليفلة ملونة', category: PantryCategory.vegetables, aliases: ['فلفل حلو']),
    Ingredient(id: 'green_chili', nameAr: 'فلفل أخضر حار', category: PantryCategory.vegetables),
    Ingredient(id: 'carrot', nameAr: 'جزر', category: PantryCategory.vegetables),
    Ingredient(id: 'zucchini', nameAr: 'كوسا', category: PantryCategory.vegetables),
    Ingredient(id: 'peas', nameAr: 'بازيلاء', category: PantryCategory.vegetables, aliases: ['بازلاء']),
    Ingredient(id: 'lemon', nameAr: 'ليمون', category: PantryCategory.vegetables, aliases: ['عصير ليمون']),
    Ingredient(id: 'parsley', nameAr: 'بقدونس', category: PantryCategory.vegetables),
    Ingredient(id: 'mint', nameAr: 'نعناع أخضر', category: PantryCategory.vegetables, aliases: ['نعنع']),
    Ingredient(id: 'coriander_fresh', nameAr: 'كزبرة خضراء', category: PantryCategory.vegetables),
    Ingredient(id: 'molokhia', nameAr: 'ملوخية مفرومة', category: PantryCategory.vegetables),

    // Proteins (دجاج ولحوم)
    Ingredient(id: 'chicken_breast', nameAr: 'صدور دجاج', category: PantryCategory.proteins, aliases: ['دجاج']),
    Ingredient(id: 'chicken_thighs', nameAr: 'أفخاذ دجاج', category: PantryCategory.proteins, aliases: ['دجاج']),
    Ingredient(id: 'minced_beef', nameAr: 'لحمة مفرومة', category: PantryCategory.proteins, aliases: ['كفتة', 'لحم']),
    Ingredient(id: 'chicken_liver', nameAr: 'كبدة دجاج', category: PantryCategory.proteins),

    // Dairy & Eggs (بيض وألبان وأجبان)
    Ingredient(id: 'egg', nameAr: 'بيض', category: PantryCategory.dairyEggs),
    Ingredient(id: 'yogurt', nameAr: 'لبن رائب', category: PantryCategory.dairyEggs, aliases: ['زبادي']),
    Ingredient(id: 'labneh', nameAr: 'لبنة', category: PantryCategory.dairyEggs),
    Ingredient(id: 'white_cheese', nameAr: 'جبنة بيضاء', category: PantryCategory.dairyEggs, aliases: ['جبن', 'جبنة']),
    Ingredient(id: 'mozzarella', nameAr: 'جبنة موزاريلا', category: PantryCategory.dairyEggs, aliases: ['جبنة مبشورة']),
    Ingredient(id: 'butter', nameAr: 'زبدة', category: PantryCategory.dairyEggs),
    Ingredient(id: 'milk', nameAr: 'حليب', category: PantryCategory.dairyEggs),

    // Grains & Legumes (حبوب وبقوليات)
    Ingredient(id: 'rice', nameAr: 'أرز', category: PantryCategory.grainsLegumes, aliases: ['رز']),
    Ingredient(id: 'vermicelli', nameAr: 'شعيرية', category: PantryCategory.grainsLegumes),
    Ingredient(id: 'pasta', nameAr: 'معكرونة', category: PantryCategory.grainsLegumes, aliases: ['باستا']),
    Ingredient(id: 'brown_lentils', nameAr: 'عدس بني', category: PantryCategory.grainsLegumes, aliases: ['عدس']),
    Ingredient(id: 'red_lentils', nameAr: 'عدس أحمر', category: PantryCategory.grainsLegumes, aliases: ['عدس مجروش']),
    Ingredient(id: 'bulgur', nameAr: 'برغل خشن', category: PantryCategory.grainsLegumes, aliases: ['برغل']),
    Ingredient(id: 'white_beans', nameAr: 'فاصوليا بيضاء', category: PantryCategory.grainsLegumes),
    Ingredient(id: 'chickpeas', nameAr: 'حمص مسلوق', category: PantryCategory.grainsLegumes, aliases: ['حمص']),
    Ingredient(id: 'fava_beans', nameAr: 'فول مدمس', category: PantryCategory.grainsLegumes, aliases: ['فول']),

    // Canned & Sauces (معلبات وصلصات)
    Ingredient(id: 'olive_oil', nameAr: 'زيت زيتون', category: PantryCategory.cannedSauces),
    Ingredient(id: 'tomato_paste', nameAr: 'معجون طماطم', category: PantryCategory.cannedSauces, aliases: ['رب البندورة']),
    Ingredient(id: 'tahini', nameAr: 'طحينة', category: PantryCategory.cannedSauces),
    Ingredient(id: 'pomegranate_molasses', nameAr: 'دبس رمان', category: PantryCategory.cannedSauces),
    Ingredient(id: 'vinegar', nameAr: 'خل', category: PantryCategory.cannedSauces),

    // Bread & Pastry (خبز ومعجنات)
    Ingredient(id: 'arabic_bread', nameAr: 'خبز عربي', category: PantryCategory.breadPastry, aliases: ['خبز']),
    Ingredient(id: 'saj_bread', nameAr: 'خبز شراك أو تورتيلا', category: PantryCategory.breadPastry, aliases: ['خبز صاج']),
    Ingredient(id: 'flour', nameAr: 'طحين', category: PantryCategory.breadPastry, aliases: ['دقيق']),

    // Spices & Herbs (بهارات ومطيبات)
    Ingredient(id: 'cumin', nameAr: 'كمون', category: PantryCategory.spicesHerbs),
    Ingredient(id: 'seven_spices', nameAr: 'سبع بهارات', category: PantryCategory.spicesHerbs, aliases: ['بهارات مشكلة']),
    Ingredient(id: 'sumac', nameAr: 'سماق', category: PantryCategory.spicesHerbs),
    Ingredient(id: 'zaatar', nameAr: 'زعتر', category: PantryCategory.spicesHerbs),
    Ingredient(id: 'turmeric', nameAr: 'كركم', category: PantryCategory.spicesHerbs),
    Ingredient(id: 'cinnamon', nameAr: 'قرفة', category: PantryCategory.spicesHerbs),
    Ingredient(id: 'paprika', nameAr: 'بابريكا', category: PantryCategory.spicesHerbs),
    Ingredient(id: 'kabsa_spices', nameAr: 'بهارات كبسة', category: PantryCategory.spicesHerbs),
    Ingredient(id: 'dried_mint', nameAr: 'نعناع يابس', category: PantryCategory.spicesHerbs),
  ];

  static final Map<String, Ingredient> ingredientById = <String, Ingredient>{
    for (final ing in ingredients) ing.id: ing,
  };

  /// 30 practical Arabic kitchen substitutions.
  static const List<IngredientSubstitute> substitutes = <IngredientSubstitute>[
    IngredientSubstitute(
      ingredientId: 'butter',
      substituteTitleAr: 'زيت زيتون أو سمنة',
      detailsAr: 'استخدم نفس الكمية من زيت الزيتون أو السمنة البلدية، وللتحمير أضف رشة ملح خفيفة.',
    ),
    IngredientSubstitute(
      ingredientId: 'pomegranate_molasses',
      substituteTitleAr: 'عصير ليمون مع قليل من العسل أو السكر',
      detailsAr: 'اخلط ملعقة كبيرة عصير ليمون مع نصف ملعقة صغيرة عسل أو دبس تمر أو رشة سكر وقطرة خل.',
    ),
    IngredientSubstitute(
      ingredientId: 'yogurt',
      substituteTitleAr: 'لبنة مخففة بماء أو حليب مع عصرة ليمون',
      detailsAr: 'اخلط ملعقتين لبنة مع ملعقة ماء حتى تصبح بقوام اللبن، أو أضف ملعقة ليمون لكوب حليب.',
    ),
    IngredientSubstitute(
      ingredientId: 'parsley',
      substituteTitleAr: 'كزبرة خضراء أو نعناع أخضر',
      detailsAr: 'استبدله بنفس الكمية من الكزبرة المفرومة أو نصف الكمية من النعناع المفروم.',
    ),
    IngredientSubstitute(
      ingredientId: 'tomato_paste',
      substituteTitleAr: 'طماطم مبشورة مطبوخة',
      detailsAr: 'ابشر حبتين بندورة واطبخها على نار هادئة حتى تتبخر السوائل وتتركز الصلصة.',
    ),
    IngredientSubstitute(
      ingredientId: 'garlic',
      substituteTitleAr: 'ثوم بودرة أو بصل أخضر',
      detailsAr: 'كل فص ثوم طازج يعادل ربع ملعقة صغيرة ثوم بودرة.',
    ),
    IngredientSubstitute(
      ingredientId: 'lemon',
      substituteTitleAr: 'خل أبيض أو خل تفاح أو سماق',
      detailsAr: 'استخدم نصف الكمية من الخل، أو رشة سماق للسلطات والمشاوي.',
    ),
    IngredientSubstitute(
      ingredientId: 'olive_oil',
      substituteTitleAr: 'زيت ذرة أو زبدة',
      detailsAr: 'يمكن استخدام الزيت النباتي للطبخ مع إضافة قليل من الزبدة للنكهة.',
    ),
    IngredientSubstitute(
      ingredientId: 'tahini',
      substituteTitleAr: 'لبن رائب مع قليل من زيت الزيتون',
      detailsAr: 'للسلطة أو الفول، استخدم اللبن الرائب مع رشة كمون وزيت زيتون كبديل أخف.',
    ),
    IngredientSubstitute(
      ingredientId: 'sumac',
      substituteTitleAr: 'عصير ليمون مع قشر ليمون مبشور',
      detailsAr: 'يعطي الحموضة المنعشة المطلوبة في الفتوش والمسخن.',
    ),
    IngredientSubstitute(
      ingredientId: 'seven_spices',
      substituteTitleAr: 'فلفل أسود + قرفة + كمون + رشة هيل',
      detailsAr: 'اخلط نصف ملعقة فلفل أسود مع ربع ملعقة قرفة وربع ملعقة كمون.',
    ),
    IngredientSubstitute(
      ingredientId: 'kabsa_spices',
      substituteTitleAr: 'كمون + كركم + قرفة + فلفل أسود',
      detailsAr: 'امزج نصف ملعقة كمون، ربع ملعقة كركم، رشة قرفة وهيل مطحون.',
    ),
    IngredientSubstitute(
      ingredientId: 'saj_bread',
      substituteTitleAr: 'خبز عربي رقيق مفصول الطبقتين',
      detailsAr: 'افصل رغيف الخبز العربي إلى طبقتين رقيقتين واستخدمه للف المسخن أو الشاورما.',
    ),
    IngredientSubstitute(
      ingredientId: 'arabic_bread',
      substituteTitleAr: 'خبز تورتيلا أو صمون محمص',
      detailsAr: 'في الفتوش والفتة، حمص أي خبز متوفر لديك بالفرن أو المقلاة.',
    ),
    IngredientSubstitute(
      ingredientId: 'mozzarella',
      substituteTitleAr: 'جبنة بيضاء مبشورة أو قشقوان',
      detailsAr: 'أي جبنة قابلة للذوبان أو جبنة عكاوي محلاة تعطي نتيجة ممتازة.',
    ),
    IngredientSubstitute(
      ingredientId: 'white_cheese',
      substituteTitleAr: 'لبنة متماسكة أو جبنة فيتا',
      detailsAr: 'يمكن استبدالها باللبنة في الفطور أو بجبنة فيتا قليلة الملح.',
    ),
    IngredientSubstitute(
      ingredientId: 'vermicelli',
      substituteTitleAr: 'لسان عصفور أو معكرونة مكسرة ناعماً',
      detailsAr: 'حمصها بنفس طريقة الشعيرية مع الزيت قبل إضافة الأرز.',
    ),
    IngredientSubstitute(
      ingredientId: 'bulgur',
      substituteTitleAr: 'فريكة خشنة أو أرز قصير',
      detailsAr: 'تُطبخ بنفس الخطوات مع تعديل كمية الماء حسب الحاجة.',
    ),
    IngredientSubstitute(
      ingredientId: 'brown_lentils',
      substituteTitleAr: 'عدس أحمر (بمدة سلق أقصر)',
      detailsAr: 'ينضج العدس الأحمر خلال ١٢ دقيقة، لذا أضفه متأخراً قليلاً.',
    ),
    IngredientSubstitute(
      ingredientId: 'red_lentils',
      substituteTitleAr: 'عدس أصفر مجروش',
      detailsAr: 'يعطي نفس القوام الكريمي لشوربة العدس.',
    ),
    IngredientSubstitute(
      ingredientId: 'chicken_breast',
      substituteTitleAr: 'أفخاذ دجاج مسحبة',
      detailsAr: 'تعطي طراوة أعلى وتحتاج دقيقتين إضافيتين على النار.',
    ),
    IngredientSubstitute(
      ingredientId: 'chicken_thighs',
      substituteTitleAr: 'صدور دجاج بالعظم أو بدون',
      detailsAr: 'تأكد من دهنها بقليل من الزيت حتى لا تنشف بالفرن.',
    ),
    IngredientSubstitute(
      ingredientId: 'coriander_fresh',
      substituteTitleAr: 'بقدونس مفروم مع رشة كزبرة يابسة',
      detailsAr: 'مناسب جداً للتقلية مع الثوم في الملوخية والشوربات.',
    ),
    IngredientSubstitute(
      ingredientId: 'mint',
      substituteTitleAr: 'نعناع يابس مفروك',
      detailsAr: 'استبدل كل ملعقتين من النعناع الأخضر بملعقة صغيرة نعناع يابس.',
    ),
    IngredientSubstitute(
      ingredientId: 'dried_mint',
      substituteTitleAr: 'نعناع أخضر مفروم ناعماً',
      detailsAr: 'أضفه في نهاية الطبخ للحفاظ على نكهته المنعشة.',
    ),
    IngredientSubstitute(
      ingredientId: 'bell_pepper',
      substituteTitleAr: 'شرائح كوسا أو جزر رفيعة',
      detailsAr: 'تضيف قرمشة ولوناً جميلاً في المقالي والعجة.',
    ),
    IngredientSubstitute(
      ingredientId: 'milk',
      substituteTitleAr: 'ماء دافئ مع ملعقة لبن رائب أو لبنة',
      detailsAr: 'يعمل كبديل سريع في العجين والصلصات.',
    ),
    IngredientSubstitute(
      ingredientId: 'cumin',
      substituteTitleAr: 'رشة سبع بهارات مع كزبرة يابسة',
      detailsAr: 'تساعد في إعطاء نكهة دافئة للعدس والفول.',
    ),
    IngredientSubstitute(
      ingredientId: 'paprika',
      substituteTitleAr: 'رشة شطة خفيفة مع معجون طماطم',
      detailsAr: 'تمنح نفس اللون الأحمر الدافئ للتتبيلات.',
    ),
    IngredientSubstitute(
      ingredientId: 'flour',
      substituteTitleAr: 'نشاء ذرة (نصف الكمية)',
      detailsAr: 'مناسب لتكثيف الصلصات بدلاً من الطحين.',
    ),
  ];

  static Map<String, List<IngredientSubstitute>> get substitutesByIngredient {
    final map = <String, List<IngredientSubstitute>>{};
    for (final sub in substitutes) {
      map.putIfAbsent(sub.ingredientId, () => <IngredientSubstitute>[]).add(sub);
    }
    return map;
  }

  /// 3 quick pantry presets (guaranteed >= 3 recipes 100% cookable per preset).
  static const List<PantryPreset> pantryPresets = <PantryPreset>[
    PantryPreset(
      id: 'student_fridge',
      titleAr: 'ثلاجة طالب سريعة',
      subtitleAr: 'أغراض أساسية سريعة التحضير',
      icon: Icons.bolt_outlined,
      ingredientIds: <String>[
        'egg',
        'tomato',
        'potato',
        'onion',
        'garlic',
        'pasta',
        'tomato_paste',
        'white_cheese',
        'zaatar',
        'olive_oil',
        'arabic_bread',
      ],
    ),
    PantryPreset(
      id: 'full_home',
      titleAr: 'مطبخ بيت متكامل',
      subtitleAr: 'مكونات غداء وفطور وشوربات كاملة',
      icon: Icons.home_outlined,
      ingredientIds: <String>[
        'tomato',
        'onion',
        'garlic',
        'potato',
        'eggplant',
        'cucumber',
        'lettuce',
        'bell_pepper',
        'carrot',
        'lemon',
        'parsley',
        'mint',
        'chicken_breast',
        'chicken_thighs',
        'minced_beef',
        'egg',
        'yogurt',
        'white_cheese',
        'rice',
        'vermicelli',
        'pasta',
        'brown_lentils',
        'red_lentils',
        'chickpeas',
        'fava_beans',
        'olive_oil',
        'tomato_paste',
        'tahini',
        'pomegranate_molasses',
        'arabic_bread',
        'cumin',
        'seven_spices',
        'sumac',
        'zaatar',
        'turmeric',
        'cinnamon',
        'paprika',
        'kabsa_spices',
        'dried_mint',
      ],
    ),
    PantryPreset(
      id: 'breakfast_essentials',
      titleAr: 'أغراض الفطور',
      subtitleAr: 'بيض وألبان وأجبان ومقالي صباحية',
      icon: Icons.wb_sunny_outlined,
      ingredientIds: <String>[
        'egg',
        'tomato',
        'onion',
        'garlic',
        'potato',
        'bell_pepper',
        'parsley',
        'lemon',
        'fava_beans',
        'chickpeas',
        'yogurt',
        'labneh',
        'white_cheese',
        'mozzarella',
        'tahini',
        'olive_oil',
        'arabic_bread',
        'zaatar',
        'cumin',
        'flour',
      ],
    ),
  ];

  /// 26 authentic Arabic & Levantine everyday recipes.
  static const List<Recipe> recipes = <Recipe>[
    // 1. Shakshuka
    Recipe(
      id: 'shakshuka',
      titleAr: 'شكشوكة',
      subtitleAr: 'بيض مطبوخ بصلصة البندورة والفليفلة الدافئة',
      dishCategory: DishCategory.breakfast,
      prepMinutes: 5,
      cookMinutes: 12,
      defaultServings: 2,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['فطور', 'سريع', 'نباتي', 'عشاء خفيف'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'egg', amount: 4, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'tomato', amount: 3, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'bell_pepper', amount: 1, unitAr: 'حبة', isOptional: true),
        RecipeIngredient(ingredientId: 'garlic', amount: 2, unitAr: 'فص'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'tomato_paste', amount: 1, unitAr: 'م ك', isOptional: true),
        RecipeIngredient(ingredientId: 'cumin', amount: 0.5, unitAr: 'م ص', isOptional: true),
        RecipeIngredient(ingredientId: 'salt', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'black_pepper', amount: 0.25, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'سخن زيت الزيتون في مقلاة واسعة وأضف البصل المفروم والفليفلة حتى تذبل.',
          timerMinutes: 4,
          timerLabelAr: 'تذبيل البصل',
          relatedIngredientIds: ['olive_oil', 'onion', 'bell_pepper'],
        ),
        RecipeStep(
          instructionAr: 'أضف الثوم المهروس ثم البندورة المفرومة ومعجون الطماطم والملح والكمون والفلفل الأسود.',
          relatedIngredientIds: ['garlic', 'tomato', 'tomato_paste', 'cumin'],
        ),
        RecipeStep(
          instructionAr: 'اترك الصلصة تتسبك على نار هادئة حتى تثخن قليلاً.',
          timerMinutes: 5,
          timerLabelAr: 'تسبيك البندورة',
        ),
        RecipeStep(
          instructionAr: 'اصنع فجوات في الصلصة واكسر البيض فيها، ثم غطّ المقلاة على نار هادئة حتى ينضج البيض.',
          timerMinutes: 4,
          timerLabelAr: 'نضج البيض',
          relatedIngredientIds: ['egg'],
        ),
      ],
    ),

    // 2. Qalayet Bandora
    Recipe(
      id: 'qalayet_bandora',
      titleAr: 'قلاية بندورة بالثوم',
      subtitleAr: 'طبق شامي كلاسيكي سريع بالبندورة وزيت الزيتون',
      dishCategory: DishCategory.breakfast,
      prepMinutes: 5,
      cookMinutes: 12,
      defaultServings: 2,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['فطور', 'سريع', 'نباتي', 'عشاء خفيف'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'tomato', amount: 4, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'garlic', amount: 4, unitAr: 'فص'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 3, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'green_chili', amount: 1, unitAr: 'حبة', isOptional: true),
        RecipeIngredient(ingredientId: 'salt', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'arabic_bread', amount: 2, unitAr: 'رغيف', isOptional: true),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'قطّع البندورة إلى مكعبات متوسطة وافرم الثوم شرائح رفيعة.',
          relatedIngredientIds: ['tomato', 'garlic'],
        ),
        RecipeStep(
          instructionAr: 'في مقلاة على نار متوسطة، قلّب الثوم والفلفل الحار بزيت الزيتون نصف دقيقة دون أن يتغير لونه.',
          relatedIngredientIds: ['olive_oil', 'garlic', 'green_chili'],
        ),
        RecipeStep(
          instructionAr: 'أضف البندورة والملح وقلّبها على نار متوسطة حتى تذوب وتخرج عصارتها وتثخن.',
          timerMinutes: 10,
          timerLabelAr: 'قلي البندورة',
          relatedIngredientIds: ['tomato'],
        ),
      ],
    ),

    // 3. Foul with Tahini & Lemon
    Recipe(
      id: 'foul_tahini',
      titleAr: 'فول بالطحينة والليمون',
      subtitleAr: 'فطور مشبع بنكهة الكمون وزيت الزيتون',
      dishCategory: DishCategory.breakfast,
      prepMinutes: 5,
      cookMinutes: 7,
      defaultServings: 2,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['فطور', 'سريع', 'نباتي', 'مشبع'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'fava_beans', amount: 400, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'tahini', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'lemon', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'garlic', amount: 2, unitAr: 'فص'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'tomato', amount: 1, unitAr: 'حبة', isOptional: true),
        RecipeIngredient(ingredientId: 'parsley', amount: 2, unitAr: 'م ك', isOptional: true),
        RecipeIngredient(ingredientId: 'cumin', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'salt', amount: 0.5, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'سخن الفول المدمس مع قليل من مائه على نار هادئة ثم اهرسه جزئياً بالشوكة.',
          timerMinutes: 5,
          timerLabelAr: 'تسخين الفول',
          relatedIngredientIds: ['fava_beans'],
        ),
        RecipeStep(
          instructionAr: 'اخلط الطحينة مع عصير الليمون والثوم المهروس والكمون والملح وقليل من الماء الدافئ.',
          relatedIngredientIds: ['tahini', 'lemon', 'garlic', 'cumin'],
        ),
        RecipeStep(
          instructionAr: 'اسكب الفول في طبق التقديم ووزع فوقه صلصة الطحينة والبندورة والبقدونس وزيت الزيتون.',
          relatedIngredientIds: ['olive_oil', 'tomato', 'parsley'],
        ),
      ],
    ),

    // 4. Mfarakeh Batata with Eggs
    Recipe(
      id: 'mfarakeh_batata',
      titleAr: 'مفركة بطاطا بالبيض',
      subtitleAr: 'مكعبات بطاطا محمرة مع البصل والبيض',
      dishCategory: DishCategory.breakfast,
      prepMinutes: 8,
      cookMinutes: 15,
      defaultServings: 2,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['فطور', 'سريع', 'اقتصادي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'potato', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'egg', amount: 3, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'salt', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'black_pepper', amount: 0.25, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'قطّع البطاطا إلى مكعبات صغيرة جداً وافرم البصل ناعماً.',
          relatedIngredientIds: ['potato', 'onion'],
        ),
        RecipeStep(
          instructionAr: 'قلّب البصل في زيت الزيتون دقيقتين ثم أضف البطاطا والملح والفلفل الأسود وغطّ المقلاة على نار هادئة.',
          timerMinutes: 12,
          timerLabelAr: 'نضج البطاطا',
          relatedIngredientIds: ['olive_oil', 'potato'],
        ),
        RecipeStep(
          instructionAr: 'بعد طراوة البطاطا، اخفق البيض واسكبه فوقها مع التقليب حتى ينضج.',
          timerMinutes: 3,
          timerLabelAr: 'تقليب البيض',
          relatedIngredientIds: ['egg'],
        ),
      ],
    ),

    // 5. Fatteh Hummus
    Recipe(
      id: 'fatteh_hummus',
      titleAr: 'فتة حمص',
      subtitleAr: 'طبقات خبز محمص وحمص دافئ مع صلصة اللبن والطحينة',
      dishCategory: DishCategory.breakfast,
      prepMinutes: 10,
      cookMinutes: 10,
      defaultServings: 3,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['فطور', 'نباتي', 'تقليدي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'chickpeas', amount: 400, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'arabic_bread', amount: 2, unitAr: 'رغيف'),
        RecipeIngredient(ingredientId: 'yogurt', amount: 1, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'tahini', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'garlic', amount: 2, unitAr: 'فص'),
        RecipeIngredient(ingredientId: 'lemon', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'cumin', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'salt', amount: 0.5, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'قطّع الخبز العربي إلى مربعات وحمصه في مقلاة أو بالفرن حتى يقرمش.',
          timerMinutes: 6,
          timerLabelAr: 'تحميص الخبز',
          relatedIngredientIds: ['arabic_bread'],
        ),
        RecipeStep(
          instructionAr: 'سخن الحمص المسلوق مع قليل من مائه ورشة ملح وكمون.',
          timerMinutes: 4,
          timerLabelAr: 'تسخين الحمص',
          relatedIngredientIds: ['chickpeas', 'cumin'],
        ),
        RecipeStep(
          instructionAr: 'اخلط اللبن الرائب مع الطحينة وعصير الليمون والثوم المهروس والملح.',
          relatedIngredientIds: ['yogurt', 'tahini', 'lemon', 'garlic'],
        ),
        RecipeStep(
          instructionAr: 'رتّب الخبز في طبق عميق، اسقه بماء الحمص الدافئ ثم أضف الحمص وصلصة اللبن وزيت الزيتون.',
          relatedIngredientIds: ['olive_oil'],
        ),
      ],
    ),

    // 6. Vegetable Omelette (Ejjet Khodar)
    Recipe(
      id: 'ejjet_khodar',
      titleAr: 'عجة خضار',
      subtitleAr: 'عجة بيتية غنية بالبقدونس والفليفلة والبصل',
      dishCategory: DishCategory.breakfast,
      prepMinutes: 8,
      cookMinutes: 10,
      defaultServings: 2,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['فطور', 'سريع', 'عشاء خفيف'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'egg', amount: 4, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'parsley', amount: 0.5, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'bell_pepper', amount: 1, unitAr: 'حبة', isOptional: true),
        RecipeIngredient(ingredientId: 'flour', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'vegetable_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'cumin', amount: 0.5, unitAr: 'م ص', isOptional: true),
        RecipeIngredient(ingredientId: 'salt', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'black_pepper', amount: 0.25, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'اخفق البيض جيداً مع الطحين والملح والفلفل والكمون حتى يختفي التكتل.',
          relatedIngredientIds: ['egg', 'flour', 'cumin'],
        ),
        RecipeStep(
          instructionAr: 'أضف البقدونس المفروم والبصل والفليفلة المقطعة ناعماً واخلط المزيج.',
          relatedIngredientIds: ['parsley', 'onion', 'bell_pepper'],
        ),
        RecipeStep(
          instructionAr: 'اقلِ المزيج في مقلاة ساخنة مدهونة بالزيت على نار هادئة ثم اقلبها لتحمر من الجهتين.',
          timerMinutes: 8,
          timerLabelAr: 'تحمير العجة',
        ),
      ],
    ),

    // 7. Eggs with Zaatar and Cheese
    Recipe(
      id: 'eggs_zaatar_cheese',
      titleAr: 'بيض بالزعتر والجبنة',
      subtitleAr: 'فطور دافئ في ٥ دقائق بمكونات متوفرة دائماً',
      dishCategory: DishCategory.quick,
      prepMinutes: 2,
      cookMinutes: 5,
      defaultServings: 1,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['فطور', 'سريع', 'اقتصادي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'egg', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'white_cheese', amount: 50, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'zaatar', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 1, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'salt', amount: 0.25, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'سخن زيت الزيتون في مقلاة صغيرة وأضف البيض المخفوق مع رشة ملح خفيفة.',
          relatedIngredientIds: ['olive_oil', 'egg'],
        ),
        RecipeStep(
          instructionAr: 'قبل أن يجف السطح تماماً، فتّت الجبنة البيضاء ورش الزعتر وغطّ المقلاة دقيقة واحدة.',
          timerMinutes: 3,
          timerLabelAr: 'ذوبان الجبنة',
          relatedIngredientIds: ['white_cheese', 'zaatar'],
        ),
      ],
    ),

    // 8. Quick Pan Manakeesh
    Recipe(
      id: 'quick_manakeesh',
      titleAr: 'مناقيش سريعة بالمقلاة',
      subtitleAr: 'عجينة سريعة بدون تخمير مع الزعتر أو الجبنة',
      dishCategory: DishCategory.breakfast,
      prepMinutes: 8,
      cookMinutes: 10,
      defaultServings: 2,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['فطور', 'سريع', 'معجنات'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'flour', amount: 1.5, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'yogurt', amount: 0.5, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 3, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'zaatar', amount: 3, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'mozzarella', amount: 0.5, unitAr: 'كوب', isOptional: true),
        RecipeIngredient(ingredientId: 'salt', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 0.25, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'اعجن الطحين مع اللبن والملح وملعقة زيت زيتون وقليل من الماء حتى تتشكل عجينة طرية.',
          relatedIngredientIds: ['flour', 'yogurt', 'olive_oil'],
        ),
        RecipeStep(
          instructionAr: 'قسّم العجينة إلى كرتين وافرد كل كرة على شكل قرص رقيق.',
        ),
        RecipeStep(
          instructionAr: 'اخبز القرص في مقلاة ساخنة جافة من جهة ثم اقلبه وادهن الوجه بخليط الزعتر وزيت الزيتون أو الجبنة وغطّه.',
          timerMinutes: 6,
          timerLabelAr: 'خبز المناقيش',
          relatedIngredientIds: ['zaatar', 'mozzarella'],
        ),
      ],
    ),

    // 9. Maqluba Eggplant
    Recipe(
      id: 'maqluba_eggplant',
      titleAr: 'مقلوبة باذنجان',
      subtitleAr: 'طبقات أرز متبل مع الباذنجان والدجاج المحمر',
      dishCategory: DishCategory.lunch,
      prepMinutes: 20,
      cookMinutes: 35,
      defaultServings: 4,
      difficulty: RecipeDifficulty.medium,
      cost: RecipeCost.moderate,
      tagsAr: ['غداء', 'عائلي', 'تقليدي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'rice', amount: 2, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'eggplant', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'chicken_thighs', amount: 600, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'tomato', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'seven_spices', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'turmeric', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'cinnamon', amount: 0.25, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'vegetable_oil', amount: 4, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'salt', amount: 1.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 3, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'قطّع الباذنجان شرائح ورشه بالملح ثم اقله أو اشوه حتى يحمر، وانقع الأرز بالماء الدافئ.',
          timerMinutes: 10,
          timerLabelAr: 'تحمير الباذنجان',
          relatedIngredientIds: ['eggplant', 'rice'],
        ),
        RecipeStep(
          instructionAr: 'اسلق الدجاج مع البصل والبهارات لمدة ٢٥ دقيقة واحتفظ بالمرقة.',
          timerMinutes: 25,
          timerLabelAr: 'سلق الدجاج',
          relatedIngredientIds: ['chicken_thighs', 'onion', 'seven_spices'],
        ),
        RecipeStep(
          instructionAr: 'رتّب في قاع القدر شرائح البندورة ثم الدجاج ثم الباذنجان ثم الأرز المتبل بالكركم والقرفة.',
          relatedIngredientIds: ['tomato', 'turmeric', 'cinnamon'],
        ),
        RecipeStep(
          instructionAr: 'اسكب مرقة الدجاج الساخنة واطبخ المقلوبة على نار هادئة حتى يتشرب الأرز، ثم اقلبها في صينية.',
          timerMinutes: 20,
          timerLabelAr: 'نضج المقلوبة',
        ),
      ],
    ),

    // 10. Mujadara
    Recipe(
      id: 'mujadara',
      titleAr: 'مجدرة عدس وأرز',
      subtitleAr: 'عدس بني وأرز متبل بالكمون ومزين بالبصل المقرمش',
      dishCategory: DishCategory.lunch,
      prepMinutes: 10,
      cookMinutes: 30,
      defaultServings: 4,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['غداء', 'نباتي', 'اقتصادي', 'تقليدي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'brown_lentils', amount: 1, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'rice', amount: 1, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'onion', amount: 3, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 4, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'cumin', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'salt', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'black_pepper', amount: 0.25, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 3.5, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'اسلق العدس البني بالماء لمدة ١٥ دقيقة حتى يصبح نصف ناضج.',
          timerMinutes: 15,
          timerLabelAr: 'سلق العدس',
          relatedIngredientIds: ['brown_lentils'],
        ),
        RecipeStep(
          instructionAr: 'في مقلاة، حمّر شرائح البصل بزيت الزيتون حتى تصبح ذهبية ومقرمشة ثم ارفعها جانباً.',
          timerMinutes: 10,
          timerLabelAr: 'تحمير البصل',
          relatedIngredientIds: ['onion', 'olive_oil'],
        ),
        RecipeStep(
          instructionAr: 'أضف الأرز المغسول والكمون والملح وملعقتين من زيت البصل إلى قدر العدس، واطبخ على نار هادئة.',
          timerMinutes: 18,
          timerLabelAr: 'تهدئة المجدرة',
          relatedIngredientIds: ['rice', 'cumin'],
        ),
      ],
    ),

    // 11. Baked Chicken with Potato & Lemon
    Recipe(
      id: 'baked_chicken_potato',
      titleAr: 'دجاج بالفرن مع بطاطا وليمون',
      subtitleAr: 'صينية عائلية متبلة بالثوم والليمون وزيت الزيتون',
      dishCategory: DishCategory.lunch,
      prepMinutes: 15,
      cookMinutes: 45,
      defaultServings: 4,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.moderate,
      tagsAr: ['غداء', 'عائلي', 'فرن'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'chicken_thighs', amount: 800, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'potato', amount: 3, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'garlic', amount: 5, unitAr: 'فص'),
        RecipeIngredient(ingredientId: 'lemon', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 4, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'paprika', amount: 1, unitAr: 'م ص', isOptional: true),
        RecipeIngredient(ingredientId: 'seven_spices', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'salt', amount: 1.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'black_pepper', amount: 0.5, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'اخلط عصير الليمون وزيت الزيتون والثوم المهروس والبهارات والملح لتجهيز التتبيلة.',
          relatedIngredientIds: ['lemon', 'olive_oil', 'garlic', 'seven_spices', 'paprika'],
        ),
        RecipeStep(
          instructionAr: 'قطّع البطاطا إلى أرباع وقلبها مع الدجاج في الصينية بالتتبيلة جيداً.',
          relatedIngredientIds: ['potato', 'chicken_thighs'],
        ),
        RecipeStep(
          instructionAr: 'غطّ الصينية بورق قصدير واشوها بالفرن ٣٠ دقيقة، ثم اكشفها لتتحمر.',
          timerMinutes: 45,
          timerLabelAr: 'شوي الصينية',
        ),
      ],
    ),

    // 12. Tomato Garlic Pasta
    Recipe(
      id: 'pasta_tomato_garlic',
      titleAr: 'معكرونة بالبندورة والثوم',
      subtitleAr: 'عشاء سريع بصلصة البندورة الطازجة والزعتر',
      dishCategory: DishCategory.quick,
      prepMinutes: 5,
      cookMinutes: 15,
      defaultServings: 2,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['سريع', 'غداء', 'نباتي', 'اقتصادي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'pasta', amount: 250, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'tomato', amount: 3, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'tomato_paste', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'garlic', amount: 3, unitAr: 'فص'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'zaatar', amount: 0.5, unitAr: 'م ص', isOptional: true),
        RecipeIngredient(ingredientId: 'salt', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'black_pepper', amount: 0.25, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'اسلق المعكرونة في ماء مملح مغلي حتى تنضج مع الاحتفاظ بنصف كوب من ماء السلق.',
          timerMinutes: 10,
          timerLabelAr: 'سلق المعكرونة',
          relatedIngredientIds: ['pasta'],
        ),
        RecipeStep(
          instructionAr: 'قلّب الثوم المهروس بزيت الزيتون وأضف البندورة المبشورة ومعجون الطماطم والملح والفلفل.',
          timerMinutes: 6,
          timerLabelAr: 'تسبيك الصلصة',
          relatedIngredientIds: ['garlic', 'olive_oil', 'tomato', 'tomato_paste'],
        ),
        RecipeStep(
          instructionAr: 'أضف المعكرونة المسلوقة وقليلاً من ماء السلق والزعتر وقلّب دقيقة لتتغلف بالصلصة.',
          relatedIngredientIds: ['zaatar'],
        ),
      ],
    ),

    // 13. Quick Chicken Kabsa
    Recipe(
      id: 'quick_chicken_kabsa',
      titleAr: 'كبسة دجاج سريعة',
      subtitleAr: 'أرز بسمتي أو طويل متبل ببهارات الكبسة في قدر واحد',
      dishCategory: DishCategory.lunch,
      prepMinutes: 12,
      cookMinutes: 30,
      defaultServings: 4,
      difficulty: RecipeDifficulty.medium,
      cost: RecipeCost.moderate,
      tagsAr: ['غداء', 'عائلي', 'أرز'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'rice', amount: 2, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'chicken_breast', amount: 500, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'tomato', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'tomato_paste', amount: 1, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'carrot', amount: 1, unitAr: 'حبة', isOptional: true),
        RecipeIngredient(ingredientId: 'kabsa_spices', amount: 1.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'vegetable_oil', amount: 3, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'salt', amount: 1.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 3, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'حمّر البصل المفروم بالزيت ثم أضف قطع الدجاج وبهارات الكبسة وقلّب حتى يتغير لون الدجاج.',
          timerMinutes: 6,
          timerLabelAr: 'تشويح الدجاج',
          relatedIngredientIds: ['onion', 'chicken_breast', 'kabsa_spices'],
        ),
        RecipeStep(
          instructionAr: 'أضف البندورة المفرومة ومعجون الطماطم والجزر المبشور والماء المغلي واتركه يغلي ١٠ دقائق.',
          timerMinutes: 10,
          timerLabelAr: 'غلي المرقة',
          relatedIngredientIds: ['tomato', 'tomato_paste', 'carrot'],
        ),
        RecipeStep(
          instructionAr: 'أضف الأرز المغسول والملح وغطّ القدر على نار هادئة حتى يتشرب الأرز وينضج.',
          timerMinutes: 18,
          timerLabelAr: 'نضج الكبسة',
          relatedIngredientIds: ['rice'],
        ),
      ],
    ),

    // 14. Homemade Chicken Shawarma
    Recipe(
      id: 'homemade_shawarma',
      titleAr: 'شاورما دجاج بيتية',
      subtitleAr: 'شرائح دجاج متبلة باللبن والليمون والثوم في المقلاة',
      dishCategory: DishCategory.lunch,
      prepMinutes: 15,
      cookMinutes: 15,
      defaultServings: 3,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.moderate,
      tagsAr: ['غداء', 'سندويش', 'سريع'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'chicken_breast', amount: 500, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'yogurt', amount: 3, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'lemon', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'garlic', amount: 3, unitAr: 'فص'),
        RecipeIngredient(ingredientId: 'vinegar', amount: 1, unitAr: 'م ك', isOptional: true),
        RecipeIngredient(ingredientId: 'seven_spices', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'paprika', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'saj_bread', amount: 3, unitAr: 'رغيف'),
        RecipeIngredient(ingredientId: 'salt', amount: 1, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'قطّع الدجاج شرائح رفيعة وتبله باللبن والليمون والثوم والخل والبهارات والملح.',
          relatedIngredientIds: ['chicken_breast', 'yogurt', 'lemon', 'garlic', 'seven_spices'],
        ),
        RecipeStep(
          instructionAr: 'سخن مقلاة واسعة بزيت الزيتون وشوح الدجاج على نار عالية حتى يتحمر وينضج.',
          timerMinutes: 12,
          timerLabelAr: 'تحمير الشاورما',
          relatedIngredientIds: ['olive_oil'],
        ),
        RecipeStep(
          instructionAr: 'لف الشاورما في خبز الشراك أو التورتيلا وحمّص السندويش دقيقة في المقلاة.',
          relatedIngredientIds: ['saj_bread'],
        ),
      ],
    ),

    // 15. Peas & Carrots Stew
    Recipe(
      id: 'peas_carrots_stew',
      titleAr: 'يخنة بازيلاء وجزر',
      subtitleAr: 'طبيخ بيتي دافئ بصلصة البندورة واللحمة',
      dishCategory: DishCategory.lunch,
      prepMinutes: 10,
      cookMinutes: 25,
      defaultServings: 4,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.moderate,
      tagsAr: ['غداء', 'عائلي', 'طبيخ'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'peas', amount: 300, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'carrot', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'minced_beef', amount: 250, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'garlic', amount: 2, unitAr: 'فص'),
        RecipeIngredient(ingredientId: 'tomato_paste', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'seven_spices', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'vegetable_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'salt', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 2.5, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'قلّب البصل المفروم واللحمة بالزيت مع السبع بهارات حتى يتغير لون اللحمة.',
          timerMinutes: 6,
          timerLabelAr: 'تقليب اللحمة',
          relatedIngredientIds: ['onion', 'minced_beef', 'seven_spices'],
        ),
        RecipeStep(
          instructionAr: 'أضف مكعبات الجزر والبازيلاء والثوم ومعجون الطماطم وقلّب دقيقتين.',
          relatedIngredientIds: ['carrot', 'peas', 'garlic', 'tomato_paste'],
        ),
        RecipeStep(
          instructionAr: 'اسكب الماء والملح واترك اليخنة تتسبك على نار هادئة حتى ينضج الجزر وتثخن الصلصة.',
          timerMinutes: 20,
          timerLabelAr: 'تسبيك اليخنة',
        ),
      ],
    ),

    // 16. White Beans Stew
    Recipe(
      id: 'white_beans_stew',
      titleAr: 'فاصوليا بيضاء بالبندورة',
      subtitleAr: 'فاصوليا مطبوخة بصلصة الطماطم والثوم والكمون',
      dishCategory: DishCategory.lunch,
      prepMinutes: 10,
      cookMinutes: 25,
      defaultServings: 4,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['غداء', 'نباتي', 'طبيخ'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'white_beans', amount: 400, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'tomato', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'tomato_paste', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'garlic', amount: 3, unitAr: 'فص'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'cumin', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'salt', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 1.5, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'قلّب البصل المفروم والثوم بزيت الزيتون حتى يذبل البصل.',
          timerMinutes: 4,
          timerLabelAr: 'تذبيل البصل',
          relatedIngredientIds: ['onion', 'garlic', 'olive_oil'],
        ),
        RecipeStep(
          instructionAr: 'أضف البندورة المفرومة ومعجون الطماطم والكمون والملح وقلّب دقيقتين.',
          relatedIngredientIds: ['tomato', 'tomato_paste', 'cumin'],
        ),
        RecipeStep(
          instructionAr: 'أضف الفاصوليا البيضاء المسلوقة والماء واتركها تتسبك على نار هادئة.',
          timerMinutes: 18,
          timerLabelAr: 'تسبيك الفاصوليا',
          relatedIngredientIds: ['white_beans'],
        ),
      ],
    ),

    // 17. Musakhan Rolls
    Recipe(
      id: 'musakhan_rolls',
      titleAr: 'مسخن رول',
      subtitleAr: 'لفائف دجاج بالبصل المكرمل والسماق وزيت الزيتون',
      dishCategory: DishCategory.lunch,
      prepMinutes: 20,
      cookMinutes: 25,
      defaultServings: 4,
      difficulty: RecipeDifficulty.medium,
      cost: RecipeCost.moderate,
      tagsAr: ['غداء', 'عزيمة', 'تقليدي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'chicken_breast', amount: 500, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'onion', amount: 3, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'sumac', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 4, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'saj_bread', amount: 4, unitAr: 'رغيف'),
        RecipeIngredient(ingredientId: 'seven_spices', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'salt', amount: 1, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'اسلق أو اشوح صدور الدجاج مع رشة سبع بهارات وملح ثم فتّتها إلى شرائح.',
          timerMinutes: 12,
          timerLabelAr: 'طهي الدجاج',
          relatedIngredientIds: ['chicken_breast', 'seven_spices'],
        ),
        RecipeStep(
          instructionAr: 'ذبل شرائح البصل الكثيرة بزيت الزيتون على نار هادئة ثم أضف السماق والدجاج المفتت.',
          timerMinutes: 10,
          timerLabelAr: 'تذبيل البصل بالسماق',
          relatedIngredientIds: ['onion', 'olive_oil', 'sumac'],
        ),
        RecipeStep(
          instructionAr: 'احشِ خبز الشراك بالخليط ولفه رولات، ثم حمّرها في الفرن أو المقلاة.',
          timerMinutes: 12,
          timerLabelAr: 'تحمير الرولات',
          relatedIngredientIds: ['saj_bread'],
        ),
      ],
    ),

    // 18. Bulgur with Tomato
    Recipe(
      id: 'bulgur_tomato',
      titleAr: 'برغل ببندورة',
      subtitleAr: 'برغل خشن مطبوخ بالبندورة والبصل وزيت الزيتون',
      dishCategory: DishCategory.lunch,
      prepMinutes: 8,
      cookMinutes: 20,
      defaultServings: 3,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['غداء', 'نباتي', 'اقتصادي', 'تقليدي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'bulgur', amount: 1.5, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'tomato', amount: 3, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'tomato_paste', amount: 1, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 3, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'salt', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'black_pepper', amount: 0.25, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 2.5, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'قلّب البصل المفروم بزيت الزيتون حتى يذبل ثم أضف البندورة المفرومة ومعجون الطماطم.',
          timerMinutes: 5,
          timerLabelAr: 'تقليب البندورة',
          relatedIngredientIds: ['onion', 'olive_oil', 'tomato', 'tomato_paste'],
        ),
        RecipeStep(
          instructionAr: 'أضف البرغل الخشن المغسول والملح والفلفل وقلّب دقيقة، ثم اسكب الماء المغلي.',
          relatedIngredientIds: ['bulgur'],
        ),
        RecipeStep(
          instructionAr: 'غطّ القدر واتركه على نار هادئة حتى يتشرب البرغل السوائل تماماً.',
          timerMinutes: 15,
          timerLabelAr: 'تهدئة البرغل',
        ),
      ],
    ),

    // 19. Quick Molokhia
    Recipe(
      id: 'quick_molokhia',
      titleAr: 'ملوخية سريعة',
      subtitleAr: 'ملوخية ناعمة مع تقلية الثوم والكزبرة والدجاج',
      dishCategory: DishCategory.lunch,
      prepMinutes: 10,
      cookMinutes: 25,
      defaultServings: 4,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.moderate,
      tagsAr: ['غداء', 'عائلي', 'تقليدي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'molokhia', amount: 400, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'chicken_breast', amount: 400, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'garlic', amount: 6, unitAr: 'فص'),
        RecipeIngredient(ingredientId: 'coriander_fresh', amount: 0.5, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'lemon', amount: 1, unitAr: 'حبة', isOptional: true),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'salt', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 3, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'اسلق قطع الدجاج بالماء والملح ١٥ دقيقة ثم أضف الملوخية المفرومة وحركها على نار متوسطة.',
          timerMinutes: 15,
          timerLabelAr: 'سلق الدجاج',
          relatedIngredientIds: ['chicken_breast', 'molokhia'],
        ),
        RecipeStep(
          instructionAr: 'في مقلاة صغيرة، قلّب الثوم المهروس والكزبرة المفرومة بزيت الزيتون حتى تفوح الرائحة.',
          timerMinutes: 3,
          timerLabelAr: 'تجهيز التقلية',
          relatedIngredientIds: ['garlic', 'coriander_fresh', 'olive_oil'],
        ),
        RecipeStep(
          instructionAr: 'اسكب التقلية فوق الملوخية واتركها تغلي غلوة واحدة فقط دون غطاء، وقدّمها مع عصرة ليمون.',
          timerMinutes: 5,
          timerLabelAr: 'غلي الملوخية',
          relatedIngredientIds: ['lemon'],
        ),
      ],
    ),

    // 20. Kofta Tray with Potatoes
    Recipe(
      id: 'kofta_potato_tray',
      titleAr: 'كفتة بالصينية مع بطاطا',
      subtitleAr: 'أقراص كفتة بالبقدونس مع شرائح البطاطا وصلصة البندورة',
      dishCategory: DishCategory.lunch,
      prepMinutes: 15,
      cookMinutes: 35,
      defaultServings: 4,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.moderate,
      tagsAr: ['غداء', 'عائلي', 'فرن'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'minced_beef', amount: 500, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'potato', amount: 3, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'tomato', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'parsley', amount: 0.5, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'tomato_paste', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'seven_spices', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'salt', amount: 1.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 1, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'اعجن اللحمة المفرومة مع البصل المبشور والبقدونس والسبع بهارات والملح ثم شكّلها أقراصاً.',
          relatedIngredientIds: ['minced_beef', 'onion', 'parsley', 'seven_spices'],
        ),
        RecipeStep(
          instructionAr: 'رتّب شرائح البطاطا والبندورة مع أقراص الكفتة في صينية الفرن.',
          relatedIngredientIds: ['potato', 'tomato'],
        ),
        RecipeStep(
          instructionAr: 'ذوّب معجون الطماطم بالماء واسكبه فوق الصينية، ثم ادخلها الفرن حتى تنضج البطاطا وتتحمر.',
          timerMinutes: 35,
          timerLabelAr: 'شوي الكفتة',
          relatedIngredientIds: ['tomato_paste'],
        ),
      ],
    ),

    // 21. Chicken Liver Pan
    Recipe(
      id: 'chicken_liver_pan',
      titleAr: 'قلاية كبدة دجاج',
      subtitleAr: 'كبدة مشوحة بالثوم والليمون ودبس الرمان',
      dishCategory: DishCategory.quick,
      prepMinutes: 8,
      cookMinutes: 12,
      defaultServings: 2,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['سريع', 'غداء', 'عشاء'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'chicken_liver', amount: 400, unitAr: 'غ'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'garlic', amount: 4, unitAr: 'فص'),
        RecipeIngredient(ingredientId: 'lemon', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'pomegranate_molasses', amount: 2, unitAr: 'م ك', isOptional: true),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'cumin', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'salt', amount: 0.5, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'شوّح شرائح البصل بزيت الزيتون حتى تذبل ثم أضف الكبدة المغسولة والمصفاة على نار عالية.',
          timerMinutes: 7,
          timerLabelAr: 'تشويح الكبدة',
          relatedIngredientIds: ['onion', 'olive_oil', 'chicken_liver'],
        ),
        RecipeStep(
          instructionAr: 'أضف الثوم المهروس والكمون والملح وعصير الليمون ودبس الرمان وقلّب ٣ دقائق حتى تتسبك.',
          timerMinutes: 3,
          timerLabelAr: 'تتبيل الكبدة',
          relatedIngredientIds: ['garlic', 'cumin', 'lemon', 'pomegranate_molasses'],
        ),
      ],
    ),

    // 22. Rice with Vermicelli
    Recipe(
      id: 'rice_vermicelli',
      titleAr: 'أرز بالشعيرية',
      subtitleAr: 'طبق جانبي مثالي بجانب كل اليخنات والمشاوي',
      dishCategory: DishCategory.quick,
      prepMinutes: 5,
      cookMinutes: 18,
      defaultServings: 4,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['جانبي', 'سريع', 'اقتصادي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'rice', amount: 2, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'vermicelli', amount: 0.5, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'butter', amount: 1, unitAr: 'م ك', isOptional: true),
        RecipeIngredient(ingredientId: 'vegetable_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'salt', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 3, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'حمّص الشعيرية بالزيت والزبدة مع التحريك المستمر حتى تأخذ لوناً ذهبياً.',
          timerMinutes: 3,
          timerLabelAr: 'تحميص الشعيرية',
          relatedIngredientIds: ['vermicelli', 'butter'],
        ),
        RecipeStep(
          instructionAr: 'أضف الأرز المغسول والملح وقلّب دقيقة ثم اسكب الماء المغلي.',
          relatedIngredientIds: ['rice'],
        ),
        RecipeStep(
          instructionAr: 'غطّ القدر واطبخ على نار هادئة جداً حتى يتشرب الماء وينفش الأرز.',
          timerMinutes: 15,
          timerLabelAr: 'تهدئة الأرز',
        ),
      ],
    ),

    // 23. Red Lentil Soup
    Recipe(
      id: 'red_lentil_soup',
      titleAr: 'شوربة عدس حمراء',
      subtitleAr: 'شوربة دافئة كريمية بالعدس الأحمر والكمون والليمون',
      dishCategory: DishCategory.soups,
      prepMinutes: 8,
      cookMinutes: 22,
      defaultServings: 4,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['شوربات', 'نباتي', 'دافئ', 'اقتصادي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'red_lentils', amount: 1, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'carrot', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'potato', amount: 1, unitAr: 'حبة', isOptional: true),
        RecipeIngredient(ingredientId: 'cumin', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'turmeric', amount: 0.25, unitAr: 'م ص', isOptional: true),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'lemon', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'salt', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 4.5, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'قلّب البصل والجزر والبطاطا المقطعة بزيت الزيتون ٣ دقائق.',
          timerMinutes: 3,
          timerLabelAr: 'تقليب الخضار',
          relatedIngredientIds: ['onion', 'carrot', 'potato', 'olive_oil'],
        ),
        RecipeStep(
          instructionAr: 'أضف العدس الأحمر المغسول والماء والكمون والكركم واتركها تغلي على نار هادئة.',
          timerMinutes: 18,
          timerLabelAr: 'نضج العدس',
          relatedIngredientIds: ['red_lentils', 'cumin', 'turmeric'],
        ),
        RecipeStep(
          instructionAr: 'اخلط الشوربة حتى تصبح ناعمة وتبّلها بالملح وقدّمها مع عصرة ليمون.',
          relatedIngredientIds: ['lemon'],
        ),
      ],
    ),

    // 24. Vegetable Soup
    Recipe(
      id: 'vegetable_soup',
      titleAr: 'شوربة خضار',
      subtitleAr: 'شوربة خفيفة وصحية بالكوسا والجزر والبطاطا',
      dishCategory: DishCategory.soups,
      prepMinutes: 10,
      cookMinutes: 20,
      defaultServings: 3,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['شوربات', 'خفيف', 'نباتي', 'صحي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'zucchini', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'carrot', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'potato', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'onion', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'parsley', amount: 2, unitAr: 'م ك', isOptional: true),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 1, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'salt', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'black_pepper', amount: 0.25, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 4, unitAr: 'كوب'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'قطّع الكوسا والجزر والبطاطا والبصل إلى مكعبات متساوية.',
          relatedIngredientIds: ['zucchini', 'carrot', 'potato', 'onion'],
        ),
        RecipeStep(
          instructionAr: 'شوّح الخضار بزيت الزيتون دقيقتين ثم اسكب الماء والملح والفلفل الأسود.',
          relatedIngredientIds: ['olive_oil'],
        ),
        RecipeStep(
          instructionAr: 'اترك الشوربة على نار هادئة حتى تنضج الخضار، ورش البقدونس قبل التقديم.',
          timerMinutes: 18,
          timerLabelAr: 'نضج الخضار',
          relatedIngredientIds: ['parsley'],
        ),
      ],
    ),

    // 25. Fattoush
    Recipe(
      id: 'fattoush',
      titleAr: 'فتوش',
      subtitleAr: 'سلطة شامية مقرمشة بدبس الرمان والسماق والخبز المحمص',
      dishCategory: DishCategory.salads,
      prepMinutes: 10,
      cookMinutes: 5,
      defaultServings: 3,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['سلطات', 'نباتي', 'سريع', 'تقليدي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'lettuce', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'cucumber', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'tomato', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'parsley', amount: 0.5, unitAr: 'كوب'),
        RecipeIngredient(ingredientId: 'mint', amount: 0.25, unitAr: 'كوب', isOptional: true),
        RecipeIngredient(ingredientId: 'arabic_bread', amount: 1, unitAr: 'رغيف'),
        RecipeIngredient(ingredientId: 'lemon', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'olive_oil', amount: 3, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'pomegranate_molasses', amount: 1.5, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'sumac', amount: 1, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'salt', amount: 0.5, unitAr: 'م ص'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'قطّع الخس والخيار والبندورة والنعناع والبقدونس وضعها في وعاء التقديم.',
          relatedIngredientIds: ['lettuce', 'cucumber', 'tomato', 'parsley', 'mint'],
        ),
        RecipeStep(
          instructionAr: 'حمص قطع الخبز العربي في الفرن أو المقلاة حتى تقرمش.',
          timerMinutes: 5,
          timerLabelAr: 'تحميص الخبز',
          relatedIngredientIds: ['arabic_bread'],
        ),
        RecipeStep(
          instructionAr: 'اخلط عصير الليمون وزيت الزيتون ودبس الرمان والسماق والملح واسكبها قبل التقديم مباشرة مع الخبز.',
          relatedIngredientIds: ['lemon', 'olive_oil', 'pomegranate_molasses', 'sumac'],
        ),
      ],
    ),

    // 26. Farmer's Salad with Tahini
    Recipe(
      id: 'falahi_tahini_salad',
      titleAr: 'سلطة فلاحية بالطحينة',
      subtitleAr: 'خيار وبندورة مفرومة ناعماً بتتبيلة الطحينة والليمون',
      dishCategory: DishCategory.salads,
      prepMinutes: 7,
      cookMinutes: 0,
      defaultServings: 2,
      difficulty: RecipeDifficulty.easy,
      cost: RecipeCost.budget,
      tagsAr: ['سلطات', 'سريع', 'نباتي'],
      ingredients: <RecipeIngredient>[
        RecipeIngredient(ingredientId: 'tomato', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'cucumber', amount: 2, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'parsley', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'tahini', amount: 2, unitAr: 'م ك'),
        RecipeIngredient(ingredientId: 'lemon', amount: 1, unitAr: 'حبة'),
        RecipeIngredient(ingredientId: 'dried_mint', amount: 0.5, unitAr: 'م ص', isOptional: true),
        RecipeIngredient(ingredientId: 'salt', amount: 0.5, unitAr: 'م ص'),
        RecipeIngredient(ingredientId: 'water', amount: 2, unitAr: 'م ك'),
      ],
      steps: <RecipeStep>[
        RecipeStep(
          instructionAr: 'افرم البندورة والخيار والبقدونس مكعبات صغيرة جداً.',
          relatedIngredientIds: ['tomato', 'cucumber', 'parsley'],
        ),
        RecipeStep(
          instructionAr: 'اخلط الطحينة مع عصير الليمون والماء والملح حتى تصبح ناعمة، ثم اقلبها مع الخضار ورش النعناع اليابس.',
          relatedIngredientIds: ['tahini', 'lemon', 'dried_mint'],
        ),
      ],
    ),
  ];
}
