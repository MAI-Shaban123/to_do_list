class Quote {
  final String text;
  final String author;
  final String category;

  Quote({
    required this.text,
    required this.author,
    required this.category,
  });

  static List<Quote> quotes = [
    Quote(
      text: "The only way to do great work is to love what you do.",
      author: "Steve Jobs",
      category: "Motivational",
    ),
    Quote(
      text: "Believe you can and you're halfway there.",
      author: "Theodore Roosevelt",
      category: "Inspirational",
    ),
    Quote(
      text: "Life is what happens when you're busy making other plans.",
      author: "John Lennon",
      category: "Life",
    ),
    Quote(
      text:
          "Success is not final, failure is not fatal: it is the courage to continue that counts.",
      author: "Winston Churchill",
      category: "Success",
    ),
    Quote(
      text:
          "The greatest glory in living lies not in never falling, but in rising every time we fall.",
      author: "Nelson Mandela",
      category: "Wisdom",
    ),
    Quote(
      text: "Your time is limited, don't waste it living someone else's life.",
      author: "Steve Jobs",
      category: "Life",
    ),
    Quote(
      text:
          "The future belongs to those who believe in the beauty of their dreams.",
      author: "Eleanor Roosevelt",
      category: "Inspirational",
    ),
    Quote(
      text:
          "It is during our darkest moments that we must focus to see the light.",
      author: "Aristotle",
      category: "Motivational",
    ),
    Quote(
      text:
          "Happiness is not something ready-made. It comes from your own actions.",
      author: "Dalai Lama",
      category: "Life",
    ),
    Quote(
      text: "In the middle of difficulty lies opportunity.",
      author: "Albert Einstein",
      category: "Motivational",
    ),
    Quote(
      text: "Don’t watch the clock; do what it does. Keep going.",
      author: "Sam Levenson",
      category: "Inspirational",
    ),
    Quote(
      text: "Act as if what you do makes a difference. It does.",
      author: "William James",
      category: "Motivational",
    ),
    Quote(
      text: "You miss 100% of the shots you don’t take.",
      author: "Wayne Gretzky",
      category: "Success",
    ),
    Quote(
      text: "The purpose of our lives is to be happy.",
      author: "Dalai Lama",
      category: "Life",
    ),
    Quote(
      text: "Do what you can, with what you have, where you are.",
      author: "Theodore Roosevelt",
      category: "Motivational",
    ),
    Quote(
      text: "The best way to predict your future is to create it.",
      author: "Abraham Lincoln",
      category: "Inspirational",
    ),
    Quote(
      text: "If you want to lift yourself up, lift up someone else.",
      author: "Booker T. Washington",
      category: "Wisdom",
    ),
    Quote(
      text: "Don’t let yesterday take up too much of today.",
      author: "Will Rogers",
      category: "Life",
    ),
    Quote(
      text:
          "The harder you work for something, the greater you’ll feel when you achieve it.",
      author: "Unknown",
      category: "Motivational",
    ),
    Quote(
      text: "Everything you can imagine is real.",
      author: "Pablo Picasso",
      category: "Inspirational",
    ),
  ];
}
