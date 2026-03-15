// 柱状图配色方案
const barColors = {
    // 主色调
    primary: '#FF6B6B',
    // 渐变色系列
    gradient: [
        '#c5f0a4', // 鲜红色
         '#c4e3cb', // 青绿色
         '#c9fdd7', // 天蓝色
         '#97ecc5', // 薄荷绿
         '#cfcbf1', // 淡黄色
         '#c4e3cb', // 玫瑰粉
         '#ded5c4', // 紫色
         '#ffd2bb', // 蓝色
         '#c4e3cb', // 橙色
         '#88a6e5',
        '#bff4ed',
        '#f5ffcb'// 绿色
    ],
    // 文字颜色
    text: '#333',
	tooltip: {
        color: '#333',
    },
    // 坐标轴颜色
    axis: {
        line: '#333',
        label: '#333',
        splitLine: 'rgba(0, 0, 0, 0.1)'
    },
    // 强调状态
    emphasis: {
        itemStyle: {
            shadowBlur: 10,
            shadowColor: 'rgba(0, 0, 0, 0.5)'
        }
    },
    // 柱状图样式
    itemStyle: {
        borderRadius: [4, 4, 0, 0]
    },
	bar_opacity: 0.1,
};
