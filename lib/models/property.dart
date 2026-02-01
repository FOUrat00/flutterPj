/// ========================================
/// PROPERTY MODEL
/// Student Housing Data Model
/// ========================================

class Property {
  final String id;
  final String title;
  final List<String> images;
  final double price;
  final int bedrooms;
  final String location;
  final double rating;
  final String description;
  final String propertyType;
  final int bathrooms;
  final double area; // in square meters

  Property({
    required this.id,
    required this.title,
    required this.images,
    required this.price,
    required this.bedrooms,
    required this.location,
    required this.rating,
    required this.description,
    required this.propertyType,
    required this.bathrooms,
    required this.area,
  });
}

/// Sample property data for demonstration
class PropertyData {
  static List<Property> getSampleProperties() {
    return [
      Property(
        id: '1',
        title: 'Elegant Studio in Historical Center',
        images: [
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
          'https://images.unsplash.com/photo-1493809842364-78817add7ffb?w=800',
          'https://images.unsplash.com/photo-1567767292278-a4f21aa2d36e?w=800',
        ],
        price: 450,
        bedrooms: 1,
        location: 'Via Raffaello, Urbino',
        rating: 4.8,
        description: 'Beautiful studio apartment in the heart of Urbino\'s historical center, walking distance to university.',
        propertyType: 'Studio',
        bathrooms: 1,
        area: 35,
      ),
      Property(
        id: '2',
        title: 'Spacious 2-Bedroom Near University',
        images: [
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
          'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
          'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=800',
        ],
        price: 650,
        bedrooms: 2,
        location: 'Via Veterani, Urbino',
        rating: 4.5,
        description: 'Modern apartment perfect for sharing, with fully equipped kitchen and balcony.',
        propertyType: 'Apartment',
        bathrooms: 1,
        area: 65,
      ),
      Property(
        id: '3',
        title: 'Charming Room in Shared Apartment',
        images: [
          'https://images.unsplash.com/photo-1540518614846-7eded433c457?w=800',
          'https://images.unsplash.com/photo-1616594039964-ae9021a400a0?w=800',
          'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=800',
        ],
        price: 320,
        bedrooms: 1,
        location: 'Piazza della Repubblica, Urbino',
        rating: 4.3,
        description: 'Cozy room in a shared apartment with international students, great community atmosphere.',
        propertyType: 'Room',
        bathrooms: 1,
        area: 18,
      ),
      Property(
        id: '4',
        title: 'Luxury 3-Bedroom with View',
        images: [
          'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800',
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800',
        ],
        price: 950,
        bedrooms: 3,
        location: 'Via Bramante, Urbino',
        rating: 4.9,
        description: 'Premium apartment with stunning views of Urbino hills, modern amenities and private parking.',
        propertyType: 'Apartment',
        bathrooms: 2,
        area: 95,
      ),
      Property(
        id: '5',
        title: 'Cozy Studio with Garden Access',
        images: [
          'https://images.unsplash.com/photo-1484154218962-a197022b5858?w=800',
          'https://images.unsplash.com/photo-1502672023488-70e25813eb80?w=800',
          'https://images.unsplash.com/photo-1556020685-ae41abfc9365?w=800',
        ],
        price: 480,
        bedrooms: 1,
        location: 'Via Budassi, Urbino',
        rating: 4.6,
        description: 'Quiet studio with access to shared garden, perfect for students who love nature.',
        propertyType: 'Studio',
        bathrooms: 1,
        area: 40,
      ),
      Property(
        id: '6',
        title: 'Modern Loft near Centro Storico',
        images: [
          'https://images.unsplash.com/photo-1536376072261-38c75010e6c9?w=800',
          'https://images.unsplash.com/photo-1556912998-c57cc6b63cd7?w=800',
          'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=800',
        ],
        price: 720,
        bedrooms: 2,
        location: 'Via Mazzini, Urbino',
        rating: 4.7,
        description: 'Contemporary loft space with high ceilings and exposed brick, ideal for creative students.',
        propertyType: 'Loft',
        bathrooms: 1,
        area: 75,
      ),
    ];
  }
}
