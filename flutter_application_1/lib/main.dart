import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp(const KoristusSprintApp());
}

// ==========================================
// 1. LIHTSALT MUUDETAVAD VÄRVID JA ANDMED
// ==========================================

const Color kPrimaryColor = Color(0xFF10B981);
const Color kPrimaryDark = Color(0xFF059669);
const Color kBgColor = Color(0xFFF3F4F6);
const Color kCardColor = Color(0xFFF9FAFB);
const Color kTextColor = Color(0xFF111827);
const Color kMutedTextColor = Color(0xFF6B7280);
const Color kStreakBg = Color(0xFFFEF3C7);
const Color kStreakText = Color(0xFFD97706);

class MissionItem {
  final String title;
  final String hint;
  final int seconds;

  const MissionItem({
    required this.title,
    required this.hint,
    required this.seconds,
  });
}

class RoomData {
  final String id;
  final String name;
  final String emoji;
  final String totalTimeLabel;
  final List<MissionItem> missions;

  const RoomData({
    required this.id,
    required this.name,
    required this.emoji,
    required this.totalTimeLabel,
    required this.missions,
  });
}

class TrainerCharacter {
  final String id;
  final String name;
  final String roleTitle;
  final String emoji;
  final Color shirtColor;

  const TrainerCharacter({
    required this.id,
    required this.name,
    required this.roleTitle,
    required this.emoji,
    required this.shirtColor,
  });
}

enum ShopCategory { hat, shirt, backdrop, buddy }

class ShopItem {
  final String id;
  final String name;
  final String emoji;
  final int requiredStreakDays;
  final ShopCategory category;
  final Color? colorValue;

  const ShopItem({
    required this.id,
    required this.name,
    required this.emoji,
    required this.requiredStreakDays,
    required this.category,
    this.colorValue,
  });
}

const List<TrainerCharacter> kTrainers = [
  TrainerCharacter(
    id: 'trainer_male',
    name: 'Rasmus',
    roleTitle: 'Treener',
    emoji: '🧑‍🦱',
    shirtColor: Color(0xFF2563EB),
  ),
  TrainerCharacter(
    id: 'trainer_female',
    name: 'Sandra',
    roleTitle: 'Treener',
    emoji: '👩‍🦰',
    shirtColor: Color(0xFFEC4899),
  ),
  TrainerCharacter(
    id: 'ranger_male',
    name: 'Karl',
    roleTitle: 'Rändur',
    emoji: '🧔',
    shirtColor: Color(0xFF059669),
  ),
  TrainerCharacter(
    id: 'ranger_female',
    name: 'Liisa',
    roleTitle: 'Rändur',
    emoji: '👩🏽',
    shirtColor: Color(0xFF8B5CF6),
  ),
];

const List<ShopItem> kShopItems = [
  ShopItem(
    id: 'hat_trainer_cap',
    name: 'Punane treenerimüts',
    emoji: '🧢',
    requiredStreakDays: 3,
    category: ShopCategory.hat,
  ),
  ShopItem(
    id: 'shirt_champion',
    name: 'Meistri jope',
    emoji: '🧥',
    requiredStreakDays: 5,
    category: ShopCategory.shirt,
    colorValue: Color(0xFFDC2626),
  ),
  ShopItem(
    id: 'buddy_ember',
    name: 'Sädemekutsikas',
    emoji: '🦊',
    requiredStreakDays: 7,
    category: ShopCategory.buddy,
  ),
  ShopItem(
    id: 'bg_forest',
    name: 'Sügav metsataust',
    emoji: '🌲',
    requiredStreakDays: 10,
    category: ShopCategory.backdrop,
    colorValue: Color(0xFFD1FAE5),
  ),
  ShopItem(
    id: 'hat_legend_crown',
    name: 'Leegioni kroon',
    emoji: '👑',
    requiredStreakDays: 14,
    category: ShopCategory.hat,
  ),
  ShopItem(
    id: 'buddy_star',
    name: 'Tähekaaslane',
    emoji: '✨',
    requiredStreakDays: 18,
    category: ShopCategory.buddy,
  ),
];

const List<RoomData> kRooms = [
  RoomData(
    id: 'magamistuba',
    name: 'Magamistuba',
    emoji: '🛏️',
    totalTimeLabel: '~10 min',
    missions: [
      MissionItem(
        title: 'Korja kokku riided',
        hint: 'Mustad riided pesukorvi, puhtad toolile või kappi.',
        seconds: 180,
      ),
      MissionItem(
        title: 'Vii nõud ja pudelid kööki',
        hint: 'Kõik tassid, taldrikud ja veepudelid toast välja.',
        seconds: 120,
      ),
      MissionItem(
        title: 'Tee voodi korda',
        hint: 'Raputa tekk sirgeks ja pane padjad paika.',
        seconds: 120,
      ),
      MissionItem(
        title: 'Korrasta öökapp ja põrand',
        hint: 'Viska prügi ära ja pane laadijad ühte kohta.',
        seconds: 180,
      ),
    ],
  ),
  RoomData(
    id: 'kirjutuslaud',
    name: 'Kirjutuslaud',
    emoji: '💻',
    totalTimeLabel: '~8 min',
    missions: [
      MissionItem(
        title: 'Viska ära paberiprügi',
        hint: 'Vanad tšekid, paberid ja pakendid prügikasti.',
        seconds: 120,
      ),
      MissionItem(
        title: 'Vii nõud laualt ära',
        hint: 'Tassid ja snäkipakid kööki.',
        seconds: 90,
      ),
      MissionItem(
        title: 'Pane vihikud ja raamatud virna',
        hint: 'Kooliasjad ja märkmikud ühte nurka.',
        seconds: 150,
      ),
      MissionItem(
        title: 'Pühi laud puhtaks',
        hint: 'Tõmba lapiga tolm ja puru ära.',
        seconds: 120,
      ),
    ],
  ),
  RoomData(
    id: 'elutuba',
    name: 'Elutuba',
    emoji: '🛋️',
    totalTimeLabel: '~9 min',
    missions: [
      MissionItem(
        title: 'Kohenda diivanipadjad ja pleed',
        hint: 'Pane padjad paika ja voldi tekk kokku.',
        seconds: 120,
      ),
      MissionItem(
        title: 'Puhasta diivanilaud',
        hint: 'Nõud kööki, puldid ühte kohta.',
        seconds: 150,
      ),
      MissionItem(
        title: 'Korja kokku lahtised asjad',
        hint: 'Raamatud, laadijad ja hobiasjad oma kohale.',
        seconds: 180,
      ),
    ],
  ),
  RoomData(
    id: 'kook',
    name: 'Köök',
    emoji: '🍽️',
    totalTimeLabel: '~10 min',
    missions: [
      MissionItem(
        title: 'Pane nõud masinasse või kraanikaussi',
        hint: 'Kogu laualt ja kapilt mustad nõud kokku.',
        seconds: 180,
      ),
      MissionItem(
        title: 'Viska pakendid ja prügi ära',
        hint: 'Tühjad karbid ja kiled prügikasti.',
        seconds: 120,
      ),
      MissionItem(
        title: 'Pühi tööpinnad ja laud',
        hint: 'Tõmba niiske lapiga pinnad üle.',
        seconds: 180,
      ),
    ],
  ),
];

// ==========================================
// 2. ÄPI PÕHIRAKENDUS JA OLEK
// ==========================================

enum AppScreen { home, sprint, finish, profile, shop }

class KoristusSprintApp extends StatelessWidget {
  const KoristusSprintApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KoristusSprint',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimaryColor,
          primary: kPrimaryColor,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: kBgColor,
      ),
      home: const SprintHomeShell(),
    );
  }
}

class SprintHomeShell extends StatefulWidget {
  const SprintHomeShell({super.key});

  @override
  State<SprintHomeShell> createState() => _SprintHomeShellState();
}

class _SprintHomeShellState extends State<SprintHomeShell> {
  AppScreen _currentScreen = AppScreen.home;
  RoomData _selectedRoom = kRooms.first;
  int _missionIndex = 0;
  int _secondsLeft = 180;
  int _totalPoints = 120;
  int _streakDays = 3;
  bool _beforePhotoAdded = false;
  bool _afterPhotoAdded = false;
  Timer? _timer;

  // Igapäevane arvestus kalendripäeva (YYYY-MM-DD) järgi
  late String _activeDayKey;
  String? _lastStreakAwardedDayKey;
  bool _streakAwardedToday = false;
  final Set<String> _completedRoomsToday = {};
  String? _homeMessage;

  // Karakter ja Streak Shop (streak jääb alati alles)
  String _playerName = 'Rasmus';
  late final TextEditingController _nameController;
  TrainerCharacter _selectedTrainer = kTrainers.first;
  final Set<String> _unlockedItemIds = {};
  String? _equippedHatId;
  String? _equippedShirtId;
  String? _equippedBackdropId;
  String? _equippedBuddyId;
  String? _shopFeedback;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: _playerName);
    _activeDayKey = _todayKey();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _nameController.dispose();
    super.dispose();
  }

  String _todayKey() {
    final now = DateTime.now();
    final y = now.year.toString().padLeft(4, '0');
    final m = now.month.toString().padLeft(2, '0');
    final d = now.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  void _refreshDayIfChanged() {
    final today = _todayKey();
    if (today != _activeDayKey) {
      _activeDayKey = today;
      _completedRoomsToday.clear();
      _streakAwardedToday = _lastStreakAwardedDayKey == today;
    }
  }

  void _awardDailyStreakIfNeeded() {
    _refreshDayIfChanged();
    if (!_streakAwardedToday && _lastStreakAwardedDayKey != _activeDayKey) {
      _streakDays++;
      _streakAwardedToday = true;
      _lastStreakAwardedDayKey = _activeDayKey;
    }
  }

  ShopItem? _findItem(String? id) {
    if (id == null) return null;
    for (final item in kShopItems) {
      if (item.id == id) return item;
    }
    return null;
  }

  String _formatTime(int totalSeconds) {
    final mins = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _startSprint() {
    _refreshDayIfChanged();
    if (_completedRoomsToday.contains(_selectedRoom.id)) {
      setState(() {
        _homeMessage =
            'Blokk "${_selectedRoom.name}" on täna juba tehtud. Saad seda uuesti teha homme.';
      });
      return;
    }

    setState(() {
      _homeMessage = null;
      _currentScreen = AppScreen.sprint;
      _missionIndex = 0;
      _afterPhotoAdded = false;
    });
    _startMissionTimer();
  }

  void _startMissionTimer() {
    _timer?.cancel();
    final mission = _selectedRoom.missions[_missionIndex];
    setState(() {
      _secondsLeft = mission.seconds;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0) {
        setState(() {
          _secondsLeft--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _completeMission() {
    _refreshDayIfChanged();
    setState(() {
      _totalPoints += 30;
      // Ükskõik kas teed ainult ühe ülesande või kõik, saad sel päeval +1 streaki juurde.
      _awardDailyStreakIfNeeded();
    });

    if (_missionIndex + 1 < _selectedRoom.missions.length) {
      setState(() {
        _missionIndex++;
      });
      _startMissionTimer();
    } else {
      _timer?.cancel();
      setState(() {
        _completedRoomsToday.add(_selectedRoom.id);
        _totalPoints += 60;
        _currentScreen = AppScreen.finish;
      });
    }
  }

  void _cancelSprint() {
    _timer?.cancel();
    setState(() {
      _currentScreen = AppScreen.home;
    });
  }

  void _goHome() {
    _refreshDayIfChanged();
    _timer?.cancel();
    setState(() {
      _shopFeedback = null;
      _currentScreen = AppScreen.home;
    });
  }

  void _equipItem(ShopItem item) {
    setState(() {
      switch (item.category) {
        case ShopCategory.hat:
          _equippedHatId = _equippedHatId == item.id ? null : item.id;
        case ShopCategory.shirt:
          _equippedShirtId = _equippedShirtId == item.id ? null : item.id;
        case ShopCategory.backdrop:
          _equippedBackdropId = _equippedBackdropId == item.id ? null : item.id;
        case ShopCategory.buddy:
          _equippedBuddyId = _equippedBuddyId == item.id ? null : item.id;
      }
    });
  }

  void _handleShopAction(ShopItem item) {
    if (_unlockedItemIds.contains(item.id)) {
      _equipItem(item);
      setState(() {
        _shopFeedback = 'Varustus uuendatud: ${item.name}';
      });
      return;
    }

    if (_streakDays < item.requiredStreakDays) {
      setState(() {
        _shopFeedback =
            'Avamiseks on vaja ${item.requiredStreakDays} päeva streaki (sul on $_streakDays p).';
      });
      return;
    }

    setState(() {
      _unlockedItemIds.add(item.id);
      _equipItem(item);
      _shopFeedback =
          'Avatud! Streak jäi alles ($_streakDays p). Peal: ${item.name}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Container(
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildHeader(),
                  Expanded(child: _buildCurrentScreen()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: _goHome,
            child: const Row(
              children: [
                Text('⚡ ', style: TextStyle(fontSize: 19)),
                Text(
                  'KoristusSprint',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: kPrimaryColor,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: 'Karakter ja nimi',
                onPressed: () =>
                    setState(() => _currentScreen = AppScreen.profile),
                icon: const Icon(Icons.person_outline, color: kTextColor),
              ),
              const SizedBox(width: 4),
              InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => setState(() {
                  _shopFeedback = null;
                  _currentScreen = AppScreen.shop;
                }),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: kStreakBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '🔥 $_streakDays p',
                    style: const TextStyle(
                      color: kStreakText,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentScreen() {
    switch (_currentScreen) {
      case AppScreen.home:
        return _buildHomeScreen();
      case AppScreen.sprint:
        return _buildSprintScreen();
      case AppScreen.finish:
        return _buildFinishScreen();
      case AppScreen.profile:
        return _buildProfileScreen();
      case AppScreen.shop:
        return _buildShopScreen();
    }
  }

  // ==========================================
  // 3. KARAKTERI KAART JA EKRAANIVAATED
  // ==========================================

  Widget _buildEquippedAvatar({bool compact = false}) {
    final hat = _findItem(_equippedHatId);
    final shirt = _findItem(_equippedShirtId);
    final buddy = _findItem(_equippedBuddyId);

    final double faceSize = compact ? 32 : 40;
    final double hatSize = compact ? 15 : 18;
    final double headBlockHeight =
        faceSize + (hat != null ? hatSize * 0.65 : 4);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: faceSize + 10,
              height: headBlockHeight,
              child: Stack(
                alignment: Alignment.bottomCenter,
                clipBehavior: Clip.none,
                children: [
                  Text(
                    _selectedTrainer.emoji,
                    style: TextStyle(fontSize: faceSize, height: 1.0),
                  ),
                  if (hat != null)
                    Positioned(
                      top: 0,
                      child: Text(
                        hat.emoji,
                        style: TextStyle(fontSize: hatSize, height: 1.0),
                      ),
                    ),
                ],
              ),
            ),
            Container(
              width: compact ? 38 : 48,
              padding: const EdgeInsets.symmetric(vertical: 2),
              decoration: BoxDecoration(
                color: shirt?.colorValue ?? _selectedTrainer.shirtColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              alignment: Alignment.center,
              child: Text(
                shirt != null ? shirt.emoji : '👕',
                style: TextStyle(fontSize: compact ? 12 : 14, height: 1.0),
              ),
            ),
          ],
        ),
        if (buddy != null)
          Padding(
            padding: const EdgeInsets.only(left: 2, bottom: 2),
            child: Text(
              buddy.emoji,
              style: TextStyle(fontSize: compact ? 20 : 25, height: 1.0),
            ),
          ),
      ],
    );
  }

  Widget _buildCharacterCard({bool compact = false}) {
    final backdrop = _findItem(_equippedBackdropId);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 12 : 16),
      decoration: BoxDecoration(
        color: backdrop?.colorValue ?? kCardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          _buildEquippedAvatar(compact: compact),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _playerName.trim().isEmpty
                      ? _selectedTrainer.name
                      : _playerName.trim(),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: kTextColor,
                  ),
                ),
                Text(
                  '${_selectedTrainer.name} • ${_selectedTrainer.roleTitle}',
                  style: const TextStyle(fontSize: 12, color: kMutedTextColor),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _pillButton(
                      label: 'Vali karakter',
                      onTap: () =>
                          setState(() => _currentScreen = AppScreen.profile),
                    ),
                    _pillButton(
                      label: 'Streak Shop',
                      onTap: () => setState(() {
                        _shopFeedback = null;
                        _currentScreen = AppScreen.shop;
                      }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pillButton({required String label, required VoidCallback onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD1D5DB)),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: kTextColor,
          ),
        ),
      ),
    );
  }

  Widget _buildHomeScreen() {
    _refreshDayIfChanged();
    final isSelectedDoneToday = _completedRoomsToday.contains(_selectedRoom.id);

    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCharacterCard(compact: true),
          const SizedBox(height: 14),
          const Text(
            'Vali koristusblokk ja alusta',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: kTextColor,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Iga blokk on 1x päevas. Üksik ülesanne annab +1 streaki.',
            style: TextStyle(fontSize: 13, color: kMutedTextColor),
          ),
          if (_homeMessage != null) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: kStreakBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: kStreakText),
              ),
              child: Text(
                _homeMessage!,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: kTextColor,
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              itemCount: kRooms.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, index) {
                final room = kRooms[index];
                final isSelected = room.id == _selectedRoom.id;
                final doneToday = _completedRoomsToday.contains(room.id);

                return InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => setState(() {
                    _selectedRoom = room;
                    _homeMessage = null;
                  }),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: doneToday
                          ? const Color(0xFFF3F4F6)
                          : (isSelected ? const Color(0xFFECFDF5) : kCardColor),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: doneToday
                            ? const Color(0xFF9CA3AF)
                            : (isSelected
                                  ? kPrimaryColor
                                  : const Color(0xFFE5E7EB)),
                        width: 2,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(room.emoji, style: const TextStyle(fontSize: 28)),
                        const SizedBox(height: 6),
                        Text(
                          room.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: kTextColor,
                          ),
                        ),
                        Text(
                          doneToday ? '✓ Täna tehtud' : room.totalTimeLabel,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: doneToday
                                ? FontWeight.w700
                                : FontWeight.w400,
                            color: doneToday ? kPrimaryDark : kMutedTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => setState(() => _beforePhotoAdded = !_beforePhotoAdded),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFD1D5DB)),
              ),
              child: Text(
                _beforePhotoAdded
                    ? '✓ "Enne"-pilt märgitud'
                    : '📸 Lisa "Enne" pilt (valikuline)',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: kTextColor,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isSelectedDoneToday ? null : _startSprint,
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                isSelectedDoneToday ? 'Täna juba tehtud ✓' : 'Alusta sprinti →',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sinu karakter ja nimi',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: kTextColor,
            ),
          ),
          const SizedBox(height: 12),
          _buildCharacterCard(),
          const SizedBox(height: 18),
          const Text(
            'Nimi',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _nameController,
            maxLength: 20,
            decoration: InputDecoration(
              hintText: 'Sisesta oma nimi',
              filled: true,
              fillColor: kCardColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
              ),
            ),
            onChanged: (value) => setState(() => _playerName = value),
          ),
          const SizedBox(height: 8),
          const Text(
            'Vali karakter (mees või naine)',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: kTrainers.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.55,
            ),
            itemBuilder: (context, index) {
              final trainer = kTrainers[index];
              final selected = trainer.id == _selectedTrainer.id;
              return InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => setState(() {
                  _selectedTrainer = trainer;
                  _playerName = trainer.name;
                  _nameController.text = trainer.name;
                }),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: selected ? const Color(0xFFECFDF5) : kCardColor,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: selected ? kPrimaryColor : const Color(0xFFE5E7EB),
                      width: 2,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(trainer.emoji, style: const TextStyle(fontSize: 26)),
                      const SizedBox(height: 4),
                      Text(
                        '${trainer.name} (${trainer.roleTitle})',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _playerName = _nameController.text.trim().isEmpty
                      ? _selectedTrainer.name
                      : _nameController.text.trim();
                  _currentScreen = AppScreen.home;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Salvesta ja mine tagasi',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShopScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Streak Shop',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: kTextColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Sinu streak: $_streakDays p (ostmine ei vähenda streaki).',
                style: const TextStyle(fontSize: 13, color: kMutedTextColor),
              ),
              if (_shopFeedback != null) ...[
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: kPrimaryColor),
                  ),
                  child: Text(
                    _shopFeedback!,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: kPrimaryDark,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            itemCount: kShopItems.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = kShopItems[index];
              final unlocked = _unlockedItemIds.contains(item.id);
              final canUnlock = _streakDays >= item.requiredStreakDays;
              final equipped =
                  _equippedHatId == item.id ||
                  _equippedShirtId == item.id ||
                  _equippedBackdropId == item.id ||
                  _equippedBuddyId == item.id;

              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: equipped ? kPrimaryColor : const Color(0xFFE5E7EB),
                    width: equipped ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Text(item.emoji, style: const TextStyle(fontSize: 28)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            unlocked
                                ? (equipped ? 'Peal / kasutusel' : 'Avatud')
                                : 'Nõuab: ${item.requiredStreakDays} päeva streaki',
                            style: const TextStyle(
                              fontSize: 12,
                              color: kMutedTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => _handleShopAction(item),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: unlocked
                            ? (equipped
                                  ? kPrimaryDark
                                  : const Color(0xFFE5E7EB))
                            : (canUnlock
                                  ? kPrimaryColor
                                  : const Color(0xFFD1D5DB)),
                        foregroundColor: (unlocked && !equipped) || !canUnlock
                            ? kTextColor
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        unlocked
                            ? (equipped ? 'Eemalda' : 'Pane peale')
                            : '${item.requiredStreakDays} p',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _goHome,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text('Tagasi avalehele'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSprintScreen() {
    final mission = _selectedRoom.missions[_missionIndex];
    final progress = (_missionIndex + 1) / _selectedRoom.missions.length;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: const AlwaysStoppedAnimation<Color>(kPrimaryColor),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'MISSIOON ${_missionIndex + 1} / ${_selectedRoom.missions.length}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: kPrimaryColor,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _selectedRoom.name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: kTextColor,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    mission.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: kTextColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Juba 1 ülesande eest saad täna +1 streaki',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: kPrimaryDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    mission.hint,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      color: kMutedTextColor,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Container(
                    width: 136,
                    height: 136,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: kPrimaryColor, width: 6),
                    ),
                    child: Text(
                      _formatTime(_secondsLeft),
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: kTextColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _completeMission,
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                '✓ Tehtud! Järgmine',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _cancelSprint,
              style: OutlinedButton.styleFrom(
                foregroundColor: kTextColor,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text('Katkesta sprint'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinishScreen() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: kPrimaryColor, width: 2),
            ),
            child: Column(
              children: [
                const Text('🏆', style: TextStyle(fontSize: 36)),
                const SizedBox(height: 4),
                const Text(
                  'Sprint läbitud!',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                Text(
                  '+60 lisapunkti  •  Streak: $_streakDays p',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: kPrimaryDark,
                  ),
                ),
                Text(
                  '${_selectedRoom.name} sai korda (${_selectedRoom.missions.length} missiooni)!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13, color: kMutedTextColor),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildCompareBox(
                  title: 'ENNE',
                  label: _beforePhotoAdded ? '✓ Enne lisatud' : 'Pilt lisamata',
                  onTap: null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildCompareBox(
                  title: 'PÄRAST',
                  label: _afterPhotoAdded ? '✓ Pärast lisatud' : '+ Lisa pilt',
                  onTap: () =>
                      setState(() => _afterPhotoAdded = !_afterPhotoAdded),
                ),
              ),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _goHome,
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Tagasi avalehele',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompareBox({
    required String title,
    required String label,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: kCardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Container(
              height: 105,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: kMutedTextColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
