// data/models.dart
import 'package:flutter/material.dart';

class Wallpaper {
  final String id;
  final String name;
  final String category;
  final String imagePath;
  final List<String> tags;
  final String description;

  Wallpaper({
    required this.id,
    required this.name,
    required this.category,
    required this.imagePath,
    required this.tags,
    required this.description,
  });
}

class Category {
  final String id;
  final String title;
  final String description;
  final String imagePath; // Thumbnail for the category
  final List<Wallpaper> wallpapers;

  Category({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.wallpapers,
  });
}

// Dummy data to make the app runnable
// NOW UPDATED with 6 images for ALL categories
class DummyData {
  static List<Category> getCategories() {
    return [
      Category(
        id: 'c1',
        title: 'Nature',
        description: 'Mountains, Forest and Landscapes',
        imagePath: 'assets/images/abo.jpg', // Your category thumbnail
        wallpapers: [
          Wallpaper(id: 'w1', name: 'Nature 1', category: 'Nature', imagePath: 'assets/images/nature1.jpg', tags: ['Nature', 'Ambience', 'Flowers'], description: 'A beautiful mountain landscape.'),
          Wallpaper(id: 'w2', name: 'Nature 2', category: 'Nature', imagePath: 'assets/images/nature2.jpg', tags: ['Nature', 'Forest'], description: 'A serene forest path in autumn.'),
          Wallpaper(id: 'w3', name: 'Nature 3', category: 'Nature', imagePath: 'assets/images/nature3.jpg', tags: ['Nature', 'Water'], description: 'Calm lake reflecting the sky.'),
          Wallpaper(id: 'w4', name: 'Nature 4', category: 'Nature', imagePath: 'assets/images/nature4.jpg', tags: ['Nature', 'Sky'], description: 'Pink clouds at sunset.'),
          Wallpaper(id: 'w5', name: 'Nature 5', category: 'Nature', imagePath: 'assets/images/nature5.jpg', tags: ['Nature', 'Night'], description: 'Starry night sky over a forest.'),
          Wallpaper(id: 'w6', name: 'Nature 6', category: 'Nature', imagePath: 'assets/images/nature6.jpg', tags: ['Nature', 'Coast'], description: 'Rocky coastline at dusk.'),
        ],
      ),
      Category(
        id: 'c2',
        title: 'Abstract',
        description: 'Modern Geometric and artistic designs',
        imagePath: 'assets/images/uuu.jpg', // Your category thumbnail
        wallpapers: [
          Wallpaper(id: 'w7', name: 'Abstract 1', category: 'Abstract', imagePath: 'assets/images/abstract1.jpg', tags: ['Abstract', 'Color'], description: 'Colorful paint swirls.'),
          Wallpaper(id: 'w8', name: 'Abstract 2', category: 'Abstract', imagePath: 'assets/images/abstract2.jpg', tags: ['Abstract', 'Lines'], description: 'Geometric line patterns.'),
          Wallpaper(id: 'w9', name: 'Abstract 3', category: 'Abstract', imagePath: 'assets/images/abstract3.jpg', tags: ['Abstract', 'Shapes'], description: 'Floating 3D shapes.'),
          Wallpaper(id: 'w10', name: 'Abstract 4', category: 'Abstract', imagePath: 'assets/images/abstract4.jpg', tags: ['Abstract', 'Blue'], description: 'Wavy blue light trails.'),
          Wallpaper(id: 'w11', name: 'Abstract 5', category: 'Abstract', imagePath: 'assets/images/abstract5.jpg', tags: ['Abstract', 'Texture'], description: 'Cracked paint texture.'),
          Wallpaper(id: 'w12', name: 'Abstract 6', category: 'Abstract', imagePath: 'assets/images/abstract6.jpg', tags: ['Abstract', 'Gold'], description: 'Black and gold marble.'),
        ],
      ),
      Category(
        id: 'c3',
        title: 'Urban',
        description: 'Cities, architecture and street',
        imagePath: 'assets/images/ttth.jpg', // Your category thumbnail
        wallpapers: [
          Wallpaper(id: 'w13', name: 'Urban 1', category: 'Urban', imagePath: 'assets/images/urban1.jpg', tags: ['Urban', 'City'], description: 'Cityscape at night.'),
          Wallpaper(id: 'w14', name: 'Urban 2', category: 'Urban', imagePath: 'assets/images/urban2.jpg', tags: ['Urban', 'Street'], description: 'Rainy street with neon lights.'),
          Wallpaper(id: 'w15', name: 'Urban 3', category: 'Urban', imagePath: 'assets/images/urban3.jpg', tags: ['Urban', 'Architecture'], description: 'Modern building facade.'),
          Wallpaper(id: 'w16', name: 'Urban 4', category: 'Urban', imagePath: 'assets/images/urban4.jpg', tags: ['Urban', 'Tokyo'], description: 'A busy Tokyo crosswalk.'),
          Wallpaper(id: 'w17', name: 'Urban 5', category: 'Urban', imagePath: 'assets/images/urban5.jpg', tags: ['Urban', 'Bridge'], description: 'A long suspension bridge.'),
          Wallpaper(id: 'w18', name: 'Urban 6', category: 'Urban', imagePath: 'assets/images/urban6.jpg', tags: ['Urban', 'B&W'], description: 'Black and white skyscraper.'),
        ],
      ),
      Category(
        id: 'c4',
        title: 'Space',
        description: 'Cosmos, planets, and galaxies',
        imagePath: 'assets/images/oo.jpg', // Your category thumbnail
        wallpapers: [
          Wallpaper(id: 'w19', name: 'Space 1', category: 'Space', imagePath: 'assets/images/space1.jpg', tags: ['Space', 'Galaxy'], description: 'The Andromeda Galaxy.'),
          Wallpaper(id: 'w20', name: 'Space 2', category: 'Space', imagePath: 'assets/images/space2.jpg', tags: ['Space', 'Nebula'], description: 'The Orion Nebula.'),
          Wallpaper(id: 'w21', name: 'Space 3', category: 'Space', imagePath: 'assets/images/space3.jpg', tags: ['Space', 'Planet'], description: 'A view of Saturn and its rings.'),
          Wallpaper(id: 'w22', name: 'Space 4', category: 'Space', imagePath: 'assets/images/space4.jpg', tags: ['Space', 'Astronaut'], description: 'An astronaut on a spacewalk.'),
          Wallpaper(id: 'w23', name: 'Space 5', category: 'Space', imagePath: 'assets/images/space5.jpg', tags: ['Space', 'Earth'], description: 'View of Earth from the ISS.'),
          Wallpaper(id: 'w24', name: 'Space 6', category: 'Space', imagePath: 'assets/images/space6.jpg', tags: ['Space', 'Moon'], description: 'The dark side of the moon.'),
        ],
      ),
      Category(
        id: 'c5',
        title: 'Minimalist',
        description: 'Clean, simple, and elegant',
        imagePath: 'assets/images/pp.jpg', // Your category thumbnail
        wallpapers: [
          Wallpaper(id: 'w25', name: 'Minimal 1', category: 'Minimalist', imagePath: 'assets/images/minimalist1.jpg', tags: ['Minimal', 'Coffee'], description: 'A single cup of coffee.'),
          Wallpaper(id: 'w26', name: 'Minimal 2', category: 'Minimalist', imagePath: 'assets/images/minimalist2.jpg', tags: ['Minimal', 'Plant'], description: 'A single green leaf.'),
          Wallpaper(id: 'w27', name: 'Minimal 3', category: 'Minimalist', imagePath: 'assets/images/minimalist3.jpg', tags: ['Minimal', 'Desk'], description: 'A clean white desk setup.'),
          Wallpaper(id: 'w28', name: 'Minimal 4', category: 'Minimalist', imagePath: 'assets/images/minimalist4.jpg', tags: ['Minimal', 'Pastel'], description: 'Pastel-colored geometric shapes.'),
          Wallpaper(id: 'w29', name: 'Minimal 5', category: 'Minimalist', imagePath: 'assets/images/minimalist5.jpg', tags: ['Minimal', 'White'], description: 'White crumpled paper texture.'),
          Wallpaper(id: 'w30', name: 'Minimal 6', category: 'Minimalist', imagePath: 'assets/images/minimalist6.jpg', tags: ['Minimal', 'Quote'], description: 'A simple text quote.'),
        ],
      ),
      Category(
        id: 'c6',
        title: 'Animals',
        description: 'Wildlife and nature photography',
        imagePath: 'assets/images/Frame.png', // Your category thumbnail
        wallpapers: [
           Wallpaper(id: 'w31', name: 'Animals 1', category: 'Animals', imagePath: 'assets/images/animal1.jpg', tags: ['Animal', 'Fox'], description: 'A red fox in the wild.'),
           Wallpaper(id: 'w32', name: 'Animals 2', category: 'Animals', imagePath: 'assets/images/animal2.jpg', tags: ['Animal', 'Lion'], description: 'A lion overlooking the savanna.'),
           Wallpaper(id: 'w33', name: 'Animals 3', category: 'Animals', imagePath: 'assets/images/animal3.jpg', tags: ['Animal', 'Bird'], description: 'A colorful kingfisher.'),
           Wallpaper(id: 'w34', name: 'Animals 4', category: 'Animals', imagePath: 'assets/images/animal4.jpg', tags: ['Animal', 'Fish'], description: 'A vibrant clownfish.'),
           Wallpaper(id: 'w35', name: 'Animals 5', category: 'Animals', imagePath: 'assets/images/animal5.jpg', tags: ['Animal', 'Wolf'], description: 'A wolf howling in the snow.'),
           Wallpaper(id: 'w36', name: 'Animals 6', category: 'Animals', imagePath: 'assets/images/animal6.jpg', tags: ['Animal', 'Butterfly'], description: 'A macro shot of a butterfly.'),
        ],
      ),
    ];
  }
}