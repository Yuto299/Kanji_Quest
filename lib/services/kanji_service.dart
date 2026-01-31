import 'package:hive/hive.dart';
import '../models/kanji_model.dart';

class KanjiService {
  static const String _boxName = 'kanji_box';
  
  // 小学1年生の漢字（80字）
  static final List<Map<String, dynamic>> grade1Kanji = [
    {'character': '一', 'meaning': '一つ、最初', 'onyomi': 'イチ、イツ', 'kunyomi': 'ひと、ひと-つ', 'grade': 1, 'examples': ['一月', '一人', '一番'], 'strokeCount': 1},
    {'character': '二', 'meaning': '二つ', 'onyomi': 'ニ', 'kunyomi': 'ふた、ふた-つ', 'grade': 1, 'examples': ['二月', '二人', '二番'], 'strokeCount': 2},
    {'character': '三', 'meaning': '三つ', 'onyomi': 'サン', 'kunyomi': 'み、み-つ', 'grade': 1, 'examples': ['三月', '三人', '三番'], 'strokeCount': 3},
    {'character': '四', 'meaning': '四つ', 'onyomi': 'シ', 'kunyomi': 'よ、よ-つ、よん', 'grade': 1, 'examples': ['四月', '四人', '四番'], 'strokeCount': 5},
    {'character': '五', 'meaning': '五つ', 'onyomi': 'ゴ', 'kunyomi': 'いつ、いつ-つ', 'grade': 1, 'examples': ['五月', '五人', '五番'], 'strokeCount': 4},
    {'character': '六', 'meaning': '六つ', 'onyomi': 'ロク', 'kunyomi': 'む、む-つ', 'grade': 1, 'examples': ['六月', '六人', '六番'], 'strokeCount': 4},
    {'character': '七', 'meaning': '七つ', 'onyomi': 'シチ', 'kunyomi': 'なな、なな-つ', 'grade': 1, 'examples': ['七月', '七人', '七番'], 'strokeCount': 2},
    {'character': '八', 'meaning': '八つ', 'onyomi': 'ハチ', 'kunyomi': 'や、や-つ', 'grade': 1, 'examples': ['八月', '八人', '八番'], 'strokeCount': 2},
    {'character': '九', 'meaning': '九つ', 'onyomi': 'キュウ、ク', 'kunyomi': 'ここの、ここの-つ', 'grade': 1, 'examples': ['九月', '九人', '九番'], 'strokeCount': 2},
    {'character': '十', 'meaning': '十', 'onyomi': 'ジュウ、ジッ', 'kunyomi': 'とお、と', 'grade': 1, 'examples': ['十月', '十人', '十番'], 'strokeCount': 2},
    {'character': '日', 'meaning': '太陽、日', 'onyomi': 'ニチ、ジツ', 'kunyomi': 'ひ、か', 'grade': 1, 'examples': ['日曜日', '今日', '明日'], 'strokeCount': 4},
    {'character': '月', 'meaning': '月', 'onyomi': 'ゲツ、ガツ', 'kunyomi': 'つき', 'grade': 1, 'examples': ['一月', '月曜日', '満月'], 'strokeCount': 4},
    {'character': '火', 'meaning': '火', 'onyomi': 'カ', 'kunyomi': 'ひ', 'grade': 1, 'examples': ['火曜日', '花火', '火事'], 'strokeCount': 4},
    {'character': '水', 'meaning': '水', 'onyomi': 'スイ', 'kunyomi': 'みず', 'grade': 1, 'examples': ['水曜日', '水道', '海水'], 'strokeCount': 4},
    {'character': '木', 'meaning': '木', 'onyomi': 'モク、ボク', 'kunyomi': 'き、こ', 'grade': 1, 'examples': ['木曜日', '木', '大木'], 'strokeCount': 4},
    {'character': '金', 'meaning': '金、お金', 'onyomi': 'キン、コン', 'kunyomi': 'かね、かな', 'grade': 1, 'examples': ['金曜日', 'お金', '金色'], 'strokeCount': 8},
    {'character': '土', 'meaning': '土', 'onyomi': 'ド、ト', 'kunyomi': 'つち', 'grade': 1, 'examples': ['土曜日', '土地', '土'], 'strokeCount': 3},
    {'character': '人', 'meaning': '人', 'onyomi': 'ジン、ニン', 'kunyomi': 'ひと', 'grade': 1, 'examples': ['人', '大人', '日本人'], 'strokeCount': 2},
    {'character': '大', 'meaning': '大きい', 'onyomi': 'ダイ、タイ', 'kunyomi': 'おお、おお-きい', 'grade': 1, 'examples': ['大人', '大きい', '大切'], 'strokeCount': 3},
    {'character': '小', 'meaning': '小さい', 'onyomi': 'ショウ', 'kunyomi': 'ちい-さい、こ、お', 'grade': 1, 'examples': ['小学生', '小さい', '小川'], 'strokeCount': 3},
  ];

  // 小学2年生の漢字（サンプル20字）
  static final List<Map<String, dynamic>> grade2Kanji = [
    {'character': '引', 'meaning': '引く', 'onyomi': 'イン', 'kunyomi': 'ひ-く', 'grade': 2, 'examples': ['引く', '引力', '引用'], 'strokeCount': 4},
    {'character': '羽', 'meaning': '羽', 'onyomi': 'ウ', 'kunyomi': 'はね、は', 'grade': 2, 'examples': ['羽', '羽根', '一羽'], 'strokeCount': 6},
    {'character': '雲', 'meaning': '雲', 'onyomi': 'ウン', 'kunyomi': 'くも', 'grade': 2, 'examples': ['雲', '雲海', '白雲'], 'strokeCount': 12},
    {'character': '園', 'meaning': '園', 'onyomi': 'エン', 'kunyomi': 'その', 'grade': 2, 'examples': ['公園', '動物園', '学園'], 'strokeCount': 13},
    {'character': '遠', 'meaning': '遠い', 'onyomi': 'エン、オン', 'kunyomi': 'とお-い', 'grade': 2, 'examples': ['遠い', '遠足', '遠方'], 'strokeCount': 13},
    {'character': '何', 'meaning': '何', 'onyomi': 'カ', 'kunyomi': 'なに、なん', 'grade': 2, 'examples': ['何', '何人', '何時'], 'strokeCount': 7},
    {'character': '科', 'meaning': '科', 'onyomi': 'カ', 'kunyomi': '', 'grade': 2, 'examples': ['科学', '理科', '教科'], 'strokeCount': 9},
    {'character': '夏', 'meaning': '夏', 'onyomi': 'カ、ゲ', 'kunyomi': 'なつ', 'grade': 2, 'examples': ['夏', '夏休み', '真夏'], 'strokeCount': 10},
    {'character': '家', 'meaning': '家', 'onyomi': 'カ、ケ', 'kunyomi': 'いえ、や', 'grade': 2, 'examples': ['家', '家族', '家庭'], 'strokeCount': 10},
    {'character': '歌', 'meaning': '歌', 'onyomi': 'カ', 'kunyomi': 'うた、うた-う', 'grade': 2, 'examples': ['歌', '歌手', '校歌'], 'strokeCount': 14},
    {'character': '画', 'meaning': '画', 'onyomi': 'ガ、カク', 'kunyomi': '', 'grade': 2, 'examples': ['絵画', '画家', '映画'], 'strokeCount': 8},
    {'character': '回', 'meaning': '回る', 'onyomi': 'カイ、エ', 'kunyomi': 'まわ-る、まわ-す', 'grade': 2, 'examples': ['回る', '一回', '回転'], 'strokeCount': 6},
    {'character': '会', 'meaning': '会う', 'onyomi': 'カイ、エ', 'kunyomi': 'あ-う', 'grade': 2, 'examples': ['会う', '会社', '大会'], 'strokeCount': 6},
    {'character': '海', 'meaning': '海', 'onyomi': 'カイ', 'kunyomi': 'うみ', 'grade': 2, 'examples': ['海', '海岸', '海水'], 'strokeCount': 9},
    {'character': '絵', 'meaning': '絵', 'onyomi': 'カイ、エ', 'kunyomi': '', 'grade': 2, 'examples': ['絵', '絵本', '絵画'], 'strokeCount': 12},
    {'character': '外', 'meaning': '外', 'onyomi': 'ガイ、ゲ', 'kunyomi': 'そと、ほか、はず-す', 'grade': 2, 'examples': ['外', '外国', '海外'], 'strokeCount': 5},
    {'character': '角', 'meaning': '角', 'onyomi': 'カク', 'kunyomi': 'かど、つの', 'grade': 2, 'examples': ['角', '三角', '四角'], 'strokeCount': 7},
    {'character': '楽', 'meaning': '楽しい', 'onyomi': 'ガク、ラク', 'kunyomi': 'たの-しい', 'grade': 2, 'examples': ['楽しい', '音楽', '楽器'], 'strokeCount': 13},
    {'character': '活', 'meaning': '活きる', 'onyomi': 'カツ', 'kunyomi': 'い-きる', 'grade': 2, 'examples': ['生活', '活動', '活気'], 'strokeCount': 9},
    {'character': '間', 'meaning': '間', 'onyomi': 'カン、ケン', 'kunyomi': 'あいだ、ま', 'grade': 2, 'examples': ['時間', '人間', '空間'], 'strokeCount': 12},
  ];

  // 小学3年生の漢字（サンプル15字）
  static final List<Map<String, dynamic>> grade3Kanji = [
    {'character': '悪', 'meaning': '悪い', 'onyomi': 'アク、オ', 'kunyomi': 'わる-い', 'grade': 3, 'examples': ['悪い', '悪者', '悪天候'], 'strokeCount': 11},
    {'character': '安', 'meaning': '安い', 'onyomi': 'アン', 'kunyomi': 'やす-い', 'grade': 3, 'examples': ['安い', '安全', '不安'], 'strokeCount': 6},
    {'character': '暗', 'meaning': '暗い', 'onyomi': 'アン', 'kunyomi': 'くら-い', 'grade': 3, 'examples': ['暗い', '暗記', '明暗'], 'strokeCount': 13},
    {'character': '医', 'meaning': '医者', 'onyomi': 'イ', 'kunyomi': '', 'grade': 3, 'examples': ['医者', '医学', '医院'], 'strokeCount': 7},
    {'character': '委', 'meaning': '委ねる', 'onyomi': 'イ', 'kunyomi': 'ゆだ-ねる', 'grade': 3, 'examples': ['委員', '委員会', '委任'], 'strokeCount': 8},
    {'character': '意', 'meaning': '意味', 'onyomi': 'イ', 'kunyomi': '', 'grade': 3, 'examples': ['意味', '意見', '注意'], 'strokeCount': 13},
    {'character': '育', 'meaning': '育てる', 'onyomi': 'イク', 'kunyomi': 'そだ-てる、そだ-つ', 'grade': 3, 'examples': ['教育', '育てる', '体育'], 'strokeCount': 8},
    {'character': '員', 'meaning': '員', 'onyomi': 'イン', 'kunyomi': '', 'grade': 3, 'examples': ['委員', '会員', '社員'], 'strokeCount': 10},
    {'character': '院', 'meaning': '院', 'onyomi': 'イン', 'kunyomi': '', 'grade': 3, 'examples': ['病院', '医院', '議院'], 'strokeCount': 10},
    {'character': '飲', 'meaning': '飲む', 'onyomi': 'イン', 'kunyomi': 'の-む', 'grade': 3, 'examples': ['飲む', '飲料', '飲食'], 'strokeCount': 12},
    {'character': '運', 'meaning': '運ぶ', 'onyomi': 'ウン', 'kunyomi': 'はこ-ぶ', 'grade': 3, 'examples': ['運ぶ', '運動', '運転'], 'strokeCount': 12},
    {'character': '泳', 'meaning': '泳ぐ', 'onyomi': 'エイ', 'kunyomi': 'およ-ぐ', 'grade': 3, 'examples': ['泳ぐ', '水泳', '背泳ぎ'], 'strokeCount': 8},
    {'character': '駅', 'meaning': '駅', 'onyomi': 'エキ', 'kunyomi': '', 'grade': 3, 'examples': ['駅', '駅前', '東京駅'], 'strokeCount': 14},
    {'character': '央', 'meaning': '中央', 'onyomi': 'オウ', 'kunyomi': '', 'grade': 3, 'examples': ['中央', '中心', '央'], 'strokeCount': 5},
    {'character': '横', 'meaning': '横', 'onyomi': 'オウ', 'kunyomi': 'よこ', 'grade': 3, 'examples': ['横', '横断', '横浜'], 'strokeCount': 15},
  ];

  Future<void> initializeKanjiData() async {
    final box = await Hive.openBox(_boxName);
    
    if (box.isEmpty) {
      // データベースが空の場合、初期データを投入
      final allKanji = [...grade1Kanji, ...grade2Kanji, ...grade3Kanji];
      
      for (var kanjiData in allKanji) {
        final kanji = KanjiModel.fromMap(kanjiData);
        await box.put(kanji.character, kanji.toMap());
      }
    }
  }

  Future<List<KanjiModel>> getKanjiByGrade(int grade) async {
    final box = await Hive.openBox(_boxName);
    final List<KanjiModel> result = [];
    
    for (var key in box.keys) {
      final data = box.get(key);
      if (data != null) {
        final kanji = KanjiModel.fromMap(Map<String, dynamic>.from(data));
        if (kanji.grade == grade) {
          result.add(kanji);
        }
      }
    }
    
    return result;
  }

  Future<KanjiModel?> getKanjiByCharacter(String character) async {
    final box = await Hive.openBox(_boxName);
    final data = box.get(character);
    
    if (data != null) {
      return KanjiModel.fromMap(Map<String, dynamic>.from(data));
    }
    return null;
  }

  Future<List<KanjiModel>> getAllKanji() async {
    final box = await Hive.openBox(_boxName);
    final List<KanjiModel> result = [];
    
    for (var key in box.keys) {
      final data = box.get(key);
      if (data != null) {
        result.add(KanjiModel.fromMap(Map<String, dynamic>.from(data)));
      }
    }
    
    return result;
  }

  Future<int> getKanjiCountByGrade(int grade) async {
    final kanji = await getKanjiByGrade(grade);
    return kanji.length;
  }
}
