import Foundation

extension City {
    static let allCities: [City] = [
        City(
            name: "北京",
            coordinate: CGPoint(x: 0.65, y: 0.35),
            questions: beijingQuestions
        ),
        City(
            name: "上海",
            coordinate: CGPoint(x: 0.75, y: 0.6),
            questions: shanghaiQuestions
        ),
        City(
            name: "杭州",
            coordinate: CGPoint(x: 0.7, y: 0.65),
            questions: hangzhouQuestions
        ),
        City(
            name: "西安",
            coordinate: CGPoint(x: 0.45, y: 0.45),
            questions: xianQuestions
        ),
        City(
            name: "成都",
            coordinate: CGPoint(x: 0.35, y: 0.55),
            questions: chengduQuestions
        ),
        City(
            name: "广州",
            coordinate: CGPoint(x: 0.6, y: 0.85),
            questions: guangzhouQuestions
        ),
        City(
            name: "南京",
            coordinate: CGPoint(x: 0.72, y: 0.55),
            questions: nanjingQuestions
        ),
        City(
            name: "苏州",
            coordinate: CGPoint(x: 0.73, y: 0.52),
            questions: suzhouQuestions
        )
    ]
}

let beijingQuestions: [Question] = [
    Question(
        title: "故宫之谜",
        imageName: "beijing1",
        description: "故宫是中国明清两代的皇家宫殿，它有多少个房间？",
        options: [
            Option(text: "9999间半", isCorrect: true),
            Option(text: "8888间", isCorrect: false)
        ]
    ),
    Question(
        title: "长城雄关",
        imageName: "beijing2",
        description: "八达岭长城是北京最著名的长城景点，它始建于哪个朝代？",
        options: [
            Option(text: "明朝", isCorrect: true),
            Option(text: "秦朝", isCorrect: false)
        ]
    )
]

let shanghaiQuestions: [Question] = [
    Question(
        title: "外滩夜景",
        imageName: "shanghai1",
        description: "上海外滩的万国建筑博览群主要是什么时期建造的？",
        options: [
            Option(text: "20世纪初", isCorrect: true),
            Option(text: "19世纪中", isCorrect: false)
        ]
    ),
    Question(
        title: "东方明珠",
        imageName: "shanghai2",
        description: "东方明珠广播电视塔的高度是多少？",
        options: [
            Option(text: "468米", isCorrect: true),
            Option(text: "528米", isCorrect: false)
        ]
    )
]

let hangzhouQuestions: [Question] = [
    Question(
        title: "西湖十景",
        imageName: "hangzhou1",
        description: "西湖十景中的'断桥残雪'因哪个民间爱情故事而闻名？",
        options: [
            Option(text: "白蛇传", isCorrect: true),
            Option(text: "梁山伯与祝英台", isCorrect: false)
        ]
    ),
    Question(
        title: "灵隐禅踪",
        imageName: "hangzhou2",
        description: "灵隐寺始建于哪个朝代？",
        options: [
            Option(text: "东晋", isCorrect: true),
            Option(text: "唐朝", isCorrect: false)
        ]
    )
]

let xianQuestions: [Question] = [
    Question(
        title: "兵马俑",
        imageName: "xian1",
        description: "秦始皇兵马俑坑中，目前发现的最大俑坑是几号坑？",
        options: [
            Option(text: "一号坑", isCorrect: true),
            Option(text: "三号坑", isCorrect: false)
        ]
    ),
    Question(
        title: "大雁塔",
        imageName: "xian2",
        description: "大雁塔最初是为了存放什么而建造的？",
        options: [
            Option(text: "玄奘从印度带回的经卷", isCorrect: true),
            Option(text: "唐朝历代皇帝的舍利", isCorrect: false)
        ]
    )
]

let chengduQuestions: [Question] = [
    Question(
        title: "熊猫故乡",
        imageName: "chengdu1",
        description: "成都大熊猫繁育研究基地位于成都的哪个方向？",
        options: [
            Option(text: "北郊", isCorrect: true),
            Option(text: "南郊", isCorrect: false)
        ]
    ),
    Question(
        title: "武侯祠",
        imageName: "chengdu2",
        description: "武侯祠是纪念谁的祠堂？",
        options: [
            Option(text: "诸葛亮", isCorrect: true),
            Option(text: "刘备", isCorrect: false)
        ]
    )
]

let guangzhouQuestions: [Question] = [
    Question(
        title: "羊城传说",
        imageName: "guangzhou1",
        description: "广州被称为'羊城'，传说中有几位仙人骑着羊降临？",
        options: [
            Option(text: "五位", isCorrect: true),
            Option(text: "三位", isCorrect: false)
        ]
    )
]

let nanjingQuestions: [Question] = [
    Question(
        title: "夫子庙",
        imageName: "nanjing1",
        description: "南京夫子庙是供奉谁的庙宇？",
        options: [
            Option(text: "孔子", isCorrect: true),
            Option(text: "孟子", isCorrect: false)
        ]
    )
]

let suzhouQuestions: [Question] = [
    Question(
        title: "拙政园",
        imageName: "suzhou1",
        description: "拙政园是苏州最大的古典园林，它始建于哪个朝代？",
        options: [
            Option(text: "明朝", isCorrect: true),
            Option(text: "宋朝", isCorrect: false)
        ]
    )
]
