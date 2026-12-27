enum AgeGroup {
  child('Child (0-12)'),
  youth('Youth (13-17)'),
  adult('Adult (18-64)'),
  senior('Senior (65+)');

  final String label;
  const AgeGroup(this.label);
}

enum Gender {
  female('Female'),
  male('Male'),
  nonBinary('Non-binary'),
  preferNotToSay('Prefer not to say');

  final String label;
  const Gender(this.label);
}

enum SpecialNeed {
  medical('Medical Attention'),
  wheelchair('Wheelchair / Mobility'),
  medication('Daily Medication'),
  allergies('Severe Allergies'),
  infant('Infant Supplies'),
  pet('Service Animal / Pet');

  final String label;
  const SpecialNeed(this.label);
}
