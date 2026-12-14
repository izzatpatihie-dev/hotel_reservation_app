import 'package:flutter/material.dart';

import 'app_theme.dart';

/// Simple room model (dummy data, no database needed for this lab).
class Room {
  final String id;
  final String name;
  final String type;
  final String shortInfo;
  final String description;
  final String imageUrl;
  final int price; // RM per night
  final String bed;
  final String size;
  final int capacity;
  final List<String> facilities;

  const Room({
    required this.id,
    required this.name,
    required this.type,
    required this.shortInfo,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.bed,
    required this.size,
    required this.capacity,
    required this.facilities,
  });
}

const List<Room> kRooms = [
  Room(
    id: 'std',
    name: 'Riverside Standard',
    type: 'Standard',
    shortInfo: 'Queen bed · City view',
    description:
        'A cosy room with warm timber finishes, a work desk and a view of '
        'the Kuching city skyline. Ideal for solo travellers or couples.',
    imageUrl:
        'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=600',
    price: 220,
    bed: '1 Queen Bed',
    size: '24 m²',
    capacity: 2,
    facilities: ['Free Wi-Fi', 'Smart TV', 'Rain shower', 'Coffee maker'],
  ),
  Room(
    id: 'dlx-king',
    name: 'Heritage Deluxe King',
    type: 'Deluxe',
    shortInfo: 'King bed · River-view balcony',
    description:
        'Sarawak-inspired décor with Pua Kumbu textiles, a private balcony '
        'overlooking the Sarawak River and a deep soaking tub.',
    imageUrl:
        'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=600',
    price: 340,
    bed: '1 King Bed',
    size: '32 m²',
    capacity: 2,
    facilities: ['Free Wi-Fi', 'Balcony', 'Bathtub', 'Mini bar', 'Smart TV'],
  ),
  Room(
    id: 'dlx-twin',
    name: 'Deluxe Twin',
    type: 'Deluxe',
    shortInfo: '2 single beds · Garden view',
    description:
        'Two comfortable single beds, ideal for friends or colleagues, '
        'with a lounge corner and a view of the hotel garden.',
    imageUrl:
        'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=600',
    price: 310,
    bed: '2 Single Beds',
    size: '30 m²',
    capacity: 2,
    facilities: ['Free Wi-Fi', 'Work desk', 'Mini bar', 'Smart TV'],
  ),
  Room(
    id: 'family',
    name: 'Family Longhouse Room',
    type: 'Family',
    shortInfo: 'King + bunk beds · Up to 4 guests',
    description:
        'Inspired by the traditional longhouse, this spacious room has a '
        'king bed and a kids\' bunk-bed nook, plus a family-sized bathroom.',
    imageUrl:
        'https://images.unsplash.com/photo-1566665797739-1674de7a421a?w=600',
    price: 450,
    bed: '1 King + 1 Bunk Bed',
    size: '45 m²',
    capacity: 4,
    facilities: ['Free Wi-Fi', 'Kids corner', 'Sofa', 'Smart TV', 'Fridge'],
  ),
  Room(
    id: 'suite',
    name: 'Rajah Brooke Suite',
    type: 'Suite',
    shortInfo: 'Separate living room · Butler service',
    description:
        'A colonial-heritage suite with a separate living area, dining '
        'table, walk-in wardrobe and panoramic river views.',
    imageUrl:
        'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=600',
    price: 680,
    bed: '1 King Bed',
    size: '68 m²',
    capacity: 3,
    facilities: ['Free Wi-Fi', 'Living room', 'Bathtub', 'Butler', 'Lounge access'],
  ),
  Room(
    id: 'penthouse',
    name: 'Sky Penthouse Suite',
    type: 'Suite',
    shortInfo: 'Top floor · Private jacuzzi',
    description:
        'Our signature top-floor suite with floor-to-ceiling windows, a '
        'private jacuzzi terrace and sunset views over Mount Santubong.',
    imageUrl:
        'https://images.unsplash.com/photo-1618773928121-c32242e63f39?w=600',
    price: 980,
    bed: '1 King Bed',
    size: '95 m²',
    capacity: 4,
    facilities: ['Free Wi-Fi', 'Jacuzzi', 'Terrace', 'Butler', 'Lounge access'],
  ),
];

/// Extra services the guest can tick (Checkbox), price per night in RM.
class AddOn {
  final String name;
  final IconData icon;
  final int price;
  const AddOn(this.name, this.icon, this.price);
}

const List<AddOn> kAddOns = [
  AddOn('Wi-Fi', Icons.wifi_rounded, 0),
  AddOn('Breakfast', Icons.free_breakfast_rounded, 45),
  AddOn('Parking', Icons.local_parking_rounded, 15),
  AddOn('Pool & Spa', Icons.pool_rounded, 25),
];

const List<String> kRoomTypes = ['All', 'Standard', 'Deluxe', 'Family', 'Suite'];

/// Page 4: Room list with Slider (price), Radio buttons (room type),
/// Checkboxes (add-on facilities) and Expansion Panels (room details).
class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  double _maxPrice = 1000;
  String _selectedType = 'All';
  final Set<String> _selectedAddOns = {'Wi-Fi'};
  final Set<String> _expandedRooms = {'dlx-king'};
  String? _reservedRoomId;

  int get _addOnTotal => kAddOns
      .where((a) => _selectedAddOns.contains(a.name))
      .fold(0, (sum, a) => sum + a.price);

  List<Room> get _filteredRooms => kRooms
      .where((r) => r.price <= _maxPrice)
      .where((r) => _selectedType == 'All' || r.type == _selectedType)
      .toList();

  void _resetFilters() {
    setState(() {
      _maxPrice = 1000;
      _selectedType = 'All';
      _selectedAddOns
        ..clear()
        ..add('Wi-Fi');
    });
  }

  void _reserve(Room room) {
    setState(() => _reservedRoomId = room.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.primary,
        content: Text(
          '${room.name} reserved successfully! '
          'Total RM ${room.price + _addOnTotal}/night',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rooms = _filteredRooms;
    final reserved = kRooms.where((r) => r.id == _reservedRoomId).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Your Room'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Reset filters',
            icon: const Icon(Icons.restart_alt_rounded),
            onPressed: _resetFilters,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildFilterCard(),
            const SizedBox(height: 20),
            Text(
              'Available Rooms (${rooms.length} of ${kRooms.length})',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 12),
            if (rooms.isEmpty) _buildEmptyState(),
            ...rooms.map(_buildRoomPanel),
          ],
        ),
      ),
      bottomNavigationBar: reserved.isEmpty
          ? null
          : SafeArea(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                color: AppColors.primary,
                child: Row(
                  children: [
                    const Icon(Icons.verified_rounded, color: AppColors.gold),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '${reserved.first.name} reserved',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      'RM ${reserved.first.price + _addOnTotal}/night',
                      style: const TextStyle(
                        color: AppColors.gold,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  // ---------- Filters: Slider + Radio + Checkbox ----------
  Widget _buildFilterCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Slider: price preference
          Row(
            children: [
              const Icon(Icons.payments_outlined, color: AppColors.primaryLight),
              const SizedBox(width: 8),
              const Text('Max Price per Night', style: _labelStyle),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'RM ${_maxPrice.round()}',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          Slider(
            value: _maxPrice,
            min: 200,
            max: 1000,
            divisions: 16,
            label: 'RM ${_maxPrice.round()}',
            activeColor: AppColors.primary,
            inactiveColor: AppColors.primary.withValues(alpha: 0.15),
            onChanged: (v) => setState(() => _maxPrice = v),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('RM 200', style: _hintStyle),
                Text('RM 1000', style: _hintStyle),
              ],
            ),
          ),
          const Divider(height: 28),

          // Radio buttons: room type
          const Row(
            children: [
              Icon(Icons.category_outlined, color: AppColors.primaryLight),
              SizedBox(width: 8),
              Text('Room Type', style: _labelStyle),
            ],
          ),
          const SizedBox(height: 10),
          RadioGroup<String>(
            groupValue: _selectedType,
            onChanged: (value) =>
                setState(() => _selectedType = value ?? 'All'),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: kRoomTypes.map(_typeOption).toList(),
            ),
          ),
          const Divider(height: 28),

          // Checkboxes: additional facilities
          const Row(
            children: [
              Icon(Icons.add_task_rounded, color: AppColors.primaryLight),
              SizedBox(width: 8),
              Text('Additional Facilities', style: _labelStyle),
            ],
          ),
          const SizedBox(height: 6),
          Row(children: [
            Expanded(child: _addOnOption(kAddOns[0])),
            Expanded(child: _addOnOption(kAddOns[1])),
          ]),
          Row(children: [
            Expanded(child: _addOnOption(kAddOns[2])),
            Expanded(child: _addOnOption(kAddOns[3])),
          ]),
          const SizedBox(height: 4),
          Text(
            'Add-ons: + RM $_addOnTotal per night',
            style: const TextStyle(
              color: AppColors.primaryLight,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _typeOption(String type) {
    final selected = _selectedType == type;
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => setState(() => _selectedType = type),
      child: Container(
        padding: const EdgeInsets.only(right: 14),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary.withValues(alpha: 0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? AppColors.primary : const Color(0xFFDCE4E2),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Radio<String>(
              value: type,
              activeColor: AppColors.primary,
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            Text(
              type,
              style: TextStyle(
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                color: selected ? AppColors.primary : AppColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _addOnOption(AddOn addOn) {
    final checked = _selectedAddOns.contains(addOn.name);
    void toggle(bool value) => setState(() {
          value
              ? _selectedAddOns.add(addOn.name)
              : _selectedAddOns.remove(addOn.name);
        });

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => toggle(!checked),
      child: Row(
        children: [
          Checkbox(
            value: checked,
            activeColor: AppColors.primary,
            visualDensity: VisualDensity.compact,
            onChanged: (v) => toggle(v ?? false),
          ),
          Icon(addOn.icon, size: 18, color: AppColors.gold),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(addOn.name,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13.5)),
                Text(
                  addOn.price == 0 ? 'Free' : '+RM ${addOn.price}',
                  style: _hintStyle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------- Expansion Panel for each room ----------
  Widget _buildRoomPanel(Room room) {
    final isExpanded = _expandedRooms.contains(room.id);
    final isReserved = _reservedRoomId == room.id;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: _cardDecoration(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: ExpansionPanelList(
          elevation: 0,
          expandedHeaderPadding: EdgeInsets.zero,
          // Toggle by room id (works the same on old and new Flutter versions).
          expansionCallback: (index, _) => setState(() {
            if (!_expandedRooms.remove(room.id)) _expandedRooms.add(room.id);
          }),
          children: [
            ExpansionPanel(
              canTapOnHeader: true,
              isExpanded: isExpanded,
              backgroundColor: Colors.white,
              headerBuilder: (context, expanded) => Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    HotelImage(
                      url: room.imageUrl,
                      height: 78,
                      width: 84,
                      radius: 14,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _typeBadge(room.type),
                          const SizedBox(height: 4),
                          Text(
                            room.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                          ),
                          Text(
                            room.shortInfo,
                            overflow: TextOverflow.ellipsis,
                            style: _hintStyle,
                          ),
                          const SizedBox(height: 4),
                          Text.rich(
                            TextSpan(
                              text: 'RM ${room.price}',
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                              children: const [
                                TextSpan(
                                  text: ' /night',
                                  style: TextStyle(
                                    color: AppColors.textMuted,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              body: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(),
                    Text(room.description,
                        style: const TextStyle(
                            color: AppColors.textMuted, height: 1.45)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 16,
                      runSpacing: 6,
                      children: [
                        _detail(Icons.bed_rounded, room.bed),
                        _detail(Icons.square_foot_rounded, room.size),
                        _detail(Icons.people_alt_rounded, '${room.capacity} pax'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text('Room Facilities', style: _labelStyle),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: room.facilities
                          .map((f) => Chip(
                                label: Text(f),
                                avatar: const Icon(Icons.check_rounded,
                                    size: 16, color: AppColors.primary),
                                visualDensity: VisualDensity.compact,
                                backgroundColor: const Color(0xFFF1F5F4),
                                side: BorderSide.none,
                                labelStyle: const TextStyle(fontSize: 12),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Total incl. add-ons', style: _hintStyle),
                              Text(
                                'RM ${room.price + _addOnTotal} /night',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 130,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              minimumSize: const Size.fromHeight(46),
                              backgroundColor:
                                  isReserved ? AppColors.gold : AppColors.primary,
                            ),
                            onPressed: () => _reserve(room),
                            child: Text(isReserved ? 'Reserved' : 'Select'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: _cardDecoration(),
      child: const Column(
        children: [
          Icon(Icons.search_off_rounded, size: 48, color: AppColors.textMuted),
          SizedBox(height: 10),
          Text(
            'No rooms match your filters.\nTry a higher price or another room type.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _typeBadge(String type) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: AppColors.gold.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          type.toUpperCase(),
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
            color: AppColors.primary,
          ),
        ),
      );

  Widget _detail(IconData icon, String text) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: AppColors.primaryLight),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(fontSize: 12.5)),
        ],
      );

  BoxDecoration _cardDecoration() => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.07),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      );
}

const TextStyle _labelStyle = TextStyle(
  fontWeight: FontWeight.w600,
  color: AppColors.textDark,
);

const TextStyle _hintStyle = TextStyle(
  color: AppColors.textMuted,
  fontSize: 12,
);
