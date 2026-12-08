// DKSettingsLayout.m — 设置页布局与联动关系表；图标名取自抖音 IconSvgBundle。

#import "DKSettingsLayout.h"
#import "DKKeys.h"
#import "DKPlaybackCatalog.h"

@implementation DKSettingsRow
- (instancetype)initWithKey:(NSString *)key icon:(NSString *)icon {
    if ((self = [super init])) { _key = [key copy]; _icon = [icon copy]; }
    return self;
}
@end

@implementation DKSettingsPage
- (instancetype)initWithTitle:(NSString *)title icon:(NSString *)icon
                   identifier:(NSString *)identifier sections:(NSArray *)sections {
    return [self initWithTitle:title icon:icon identifier:identifier note:nil sections:sections];
}

- (instancetype)initWithTitle:(NSString *)title icon:(NSString *)icon identifier:(NSString *)identifier
                         note:(NSString *)note sections:(NSArray *)sections {
    if ((self = [super init])) {
        _title = [title copy];
        _icon = [icon copy];
        _identifier = [(identifier ?: title) copy];
        _note = [note copy];
        _sections = [sections copy];
    }
    return self;
}
@end

@implementation DKSettingsLink
- (instancetype)initWithTitle:(NSString *)title icon:(NSString *)icon action:(DKSettingsLinkAction)action {
    if ((self = [super init])) { _title = [title copy]; _icon = [icon copy]; _action = action; }
    return self;
}
@end

@implementation DKSettingsBlocker
- (instancetype)initWithKey:(NSString *)key match:(DKSettingsBlockerMatch)match value:(NSInteger)value
                     reason:(NSString *)reason shownValue:(NSNumber *)shownValue {
    if ((self = [super init])) {
        _key = [key copy]; _match = match; _value = value; _reason = [reason copy]; _shownValue = shownValue;
    }
    return self;
}

- (instancetype)initWithKey:(NSString *)key match:(DKSettingsBlockerMatch)match value:(NSInteger)value
                     reason:(NSString *)reason {
    return [self initWithKey:key match:match value:value reason:reason shownValue:nil];
}
@end

@implementation DKSettingsSection
- (instancetype)initWithHeader:(NSString *)header footer:(NSString *)footer rows:(NSArray *)rows {
    if ((self = [super init])) { _header = [header copy]; _footer = [footer copy]; _rows = [rows copy]; }
    return self;
}
@end

static DKSettingsRow *DKRow(NSString *key, NSString *icon) {
    return [[DKSettingsRow alloc] initWithKey:key icon:icon];
}

static DKSettingsSection *DKSection(NSString *header, NSArray *rows) {
    return [[DKSettingsSection alloc] initWithHeader:header footer:nil rows:rows];
}

static DKSettingsSection *DKSectionWithFooter(NSString *header, NSString *footer, NSArray *rows) {
    return [[DKSettingsSection alloc] initWithHeader:header footer:footer rows:rows];
}

static DKSettingsPage *DKPage(NSString *title, NSString *icon, NSArray *sections) {
    return [[DKSettingsPage alloc] initWithTitle:title icon:icon identifier:nil sections:sections];
}

// 带顶部说明的子页；identifier 给前置关系表引用入口。
static DKSettingsPage *DKNotedPage(NSString *title, NSString *icon, NSString *identifier, NSString *note, NSArray *sections) {
    return [[DKSettingsPage alloc] initWithTitle:title icon:icon identifier:identifier note:note sections:sections];
}

static NSString *const kDKDisclaimer =
    @"免责声明\n"
    @"本项目仅供学习、研究与测试使用，严禁用于任何商业用途或违法活动。使用者应自行遵守所在地法律法规及相关平台规则，"
    @"并自行承担因使用、修改或分发本项目所产生的一切风险与责任，包括但不限于账户异常、数据丢失、设备损坏及其他直接或间接损失。"
    @"项目作者及贡献者不对上述后果承担任何责任。下载或使用本项目即表示您已阅读并同意本声明。";

static NSArray<DKSettingsSection *> *DKBuildMain(void) {
    // 合包去重：首页顶栏 / 未读红点 / 播放页精简 / 长按菜单 与 DYYY 隐藏设置、顶栏移除重复，已删除。
    DKSettingsPage *interface = DKPage(@"界面精简", @"ic_eyeslash_outlined_20", @[
        DKSection(@"视频播放", @[
            DKPage(@"评论区精简", @"ic_comment_outlined_20", @[
                DKSection(@"评论区顶部标签", @[
                    DKRow(DKKeyCommentRemoveAllTopTags, @"ic_eyeslash_outlined_20"),
                    DKRow(DKKeyCommentSearchAnchorMode, @"ic_videosearch_outlined_20"),
                    DKRow(DKKeyCommentLunaAnchorMode, @"ic_quaver_outlined_20"),
                    DKRow(DKKeyCommentLocationMode, @"ic_location_outlined_20"),
                    DKRow(DKKeyCommentGameAnchorMode, @"ic_tag_outlined_20"),
                    DKRow(DKKeyCommentSeriesAnchorMode, @"ic_collection_outlined_20"),
                    DKRow(DKKeyCommentDramaAnchorMode, @"ic_video_outlined_20"),
                ]),
                DKSection(@"评论区分页", @[
                    DKRow(DKKeyCommentRemoveAllTabs, @"ic_eyeslash_outlined_20"),
                    DKRow(DKKeyCommentAIParseMode, @"ic_magic_outlined_20"),
                    DKRow(DKKeyCommentPlayerDiscussionMode, @"ic_bubbletwo_outlined_20"),
                    DKRow(DKKeyCommentStoreReviewMode, @"ic_star_outlined_20"),
                    DKRow(DKKeyCommentDramaReviewMode, @"ic_star_outlined_20"),
                ]),
                DKSection(@"评论区元素", @[
                    DKRow(DKKeyCommentReplyBottomBarMode, @"ic_comment_outlined_20"),
                    DKRow(DKKeyRemoveCommentSurvey, @"ic_emoji_outlined_20"),
                ]),
                DKSection(@"评论区图片", @[
                    DKRow(DKKeyCommentMediaCleanBottomBar, @"ic_image_outlined_20"),
                ]),
            ]),
            DKRow(DKKeyShareMenu, @"ic_share_outlined"),
        ]),
        DKSection(@"朋友页", @[
            DKPage(@"朋友页精简", @"ic_user_outlined_20", @[
                DKSection(@"顶栏", @[
                    DKRow(DKKeyFriendAvatarEntryMode, @"ic_userplus_outlined_20"),
                    DKRow(DKKeyFriendDailyMode, @"ic_clock_outlined_20"),
                    DKRow(DKKeyFriendButtonMode, @"ic_userswitch_outlined_20"),
                ]),
                DKSection(@"作品", @[
                    DKRow(DKKeyFriendRelationTagMode, @"ic_tag_outlined_20"),
                    DKRow(DKKeyFriendStoryTagMode, @"ic_tag_outlined_20"),
                    DKRow(DKKeyFriendFollowTagMode, @"ic_tag_outlined_20"),
                    DKRow(DKKeyFriendFastReplyMode, @"ic_msg_outlined_20"),
                    DKRow(DKKeyFriendSendMessageMode, @"ic_airplane_outlined_20"),
                ]),
                DKSection(@"内容", @[
                    DKRow(DKKeyFriendRemoveRecommendCard, @"ic_user_outlined_20"),
                ]),
            ]),
        ]),
        DKSection(@"消息页", @[
            DKPage(@"消息页精简", @"ic_msg_outlined_20", @[
                DKSection(@"顶栏", @[
                    DKRow(DKKeyMessageSideBarMode, @"ic_hamburgernut_outlined_20"),
                    DKRow(DKKeyMessageSlotMode, @"ic_bag_outlined_20"),
                    DKRow(DKKeyMessageSearchMode, @"ic_videosearch_outlined_20"),
                    DKRow(DKKeyMessagePlusMode, @"ic_pluscircle_outlined_20"),
                ]),
                DKSection(@"列表顶部", @[
                    DKRow(DKKeyMessageDailyMode, @"ic_clock_outlined_20"),
                    DKRow(DKKeyMessageFriendAvatarMode, @"ic_personcircleclean_outlined_20"),
                    DKRow(DKKeyMessageInteractionMode, @"ic_msgheart_outlined_20"),
                ]),
                DKSection(@"聊天页", @[
                    DKRow(DKKeyChatRemoveEmojiSuggestions, @"ic_emoji_outlined_20"),
                    DKRow(DKKeyChatPlayEntryMode, @"ic_squaresplit_outlined_20"),
                    DKRow(DKKeyChatRemovePlusPhotos, @"ic_removeimage_outlined_20"),
                    DKRow(DKKeyChatRemoveBack, @"ic_arrowleft_outlined_20"),
                    DKRow(DKKeyChatRemoveUnread, @"ic_msg_outlined_20"),
                    DKRow(DKKeyChatRemoveOnline, @"ic_user_outlined_20"),
                    DKRow(DKKeyChatRemoveCall, @"ic_phoneup_outlined"),
                    DKRow(DKKeyChatRemoveMenu, @"ic_hamburgernut_outlined_20"),
                    DKRow(DKKeyChatGroupZoneNoAutoExpand, @"ic_hamburgeruparrow_outlined_20"),
                ]),
            ]),
        ]),
        DKSection(@"个人主页", @[
            DKPage(@"个人主页精简", @"ic_personcircleclean_outlined_20", @[
                DKSection(@"顶栏", @[
                    DKRow(DKKeyProfileAddFriendMode, @"ic_userplus_outlined_20"),
                    DKRow(DKKeyProfileVisitorMode, @"ic_user_outlined_20"),
                    DKRow(DKKeyProfileSearchMode, @"ic_videosearch_outlined_20"),
                    DKRow(DKKeyProfileSideBarMode, @"ic_hamburgernut_outlined_20"),
                ]),
                DKSection(@"头像与昵称", @[
                    DKRow(DKKeyProfileAvatarPlusMode, @"ic_pluscircle_outlined_20"),
                    DKRow(DKKeyProfileSwitchAccountMode, @"ic_userswitch_outlined_20"),
                    DKRow(DKKeyProfileCapsuleMode, @"ic_magic_outlined_20"),
                ]),
                DKSection(@"数据与按钮", @[
                    DKRow(DKKeyProfileStatsMode, @"ic_module_outlined_20"),
                    DKRow(DKKeyProfileEditMode, @"ic_pensketch_outlined_20"),
                ]),
                DKSection(@"功能区", @[
                    DKRow(DKKeyProfileRemoveServiceArea, @"ic_squaresplit_outlined_20"),
                ]),
                DKSection(@"内容", @[
                    DKRow(DKKeyProfileGuideBannerMode, @"ic_cameralogo_outlined_20"),
                    DKRow(DKKeyProfileHideUGCGuide, @"ic_user_outlined_20"),
                ]),
                DKSection(@"分页", @[
                    DKRow(DKKeyProfileRemovePostTab, @"ic_video_outlined_20"),
                    DKRow(DKKeyProfileRemoveDailyTab, @"ic_clock_outlined_20"),
                    DKRow(DKKeyProfileRemoveFavoriteTab, @"ic_star_outlined_20"),
                    DKRow(DKKeyProfileRemoveLikeTab, @"ic_msgheart_outlined_20"),
                    DKRow(DKKeyProfileRemoveFootprintTab, @"ic_location_outlined_20"),
                ]),
            ]),
        ]),
        DKSection(@"搜索页", @[
            DKPage(@"搜索页精简", @"ic_videosearch_outlined_20", @[
                DKSection(@"搜索历史", @[
                    DKRow(DKKeySearchRemoveHistory, @"ic_eyeslash_outlined_20"),
                ]),
                DKSection(@"推荐与榜单", @[
                    DKRow(DKKeySearchRemoveGuess, @"ic_eyeslash_outlined_20"),
                    DKRow(DKKeySearchRemoveAllRanks, @"ic_eyeslash_outlined_20"),
                    DKRow(DKKeySearchRemoveRankFooter, @"ic_eyeslash_outlined_20"),
                ]),
                DKSection(@"输入入口", @[
                    DKRow(DKKeySearchRemoveVoice, @"ic_eyeslash_outlined_20"),
                    DKRow(DKKeySearchCameraMode, @"ic_cameralogo_outlined_20"),
                ]),
            ]),
        ]),
    ]);

    // 合包去重：移除底栏项目 / 拍摄图标 与 DYYY 隐藏底栏、图标自定义重复；
    // 弹幕改色 = DYYY「启用弹幕改色」；互动按钮更换图标 = DYYY「图标自定义」7 项；
    // 昵称文案 = DYYY 昵称缩放 / 昵称下移 / 文案下移；进度与滑条偏移 = DYYY 进度纵轴位置。
    // 以上子页与行已删除，只保留 DYYY 没有的：底栏单图标样式、拍摄按钮样式、商城标题、互动按钮位置与显示方式。
    DKSettingsPage *appearance = DKPage(@"外观定制", @"ic_magic_outlined_20", @[
        DKSection(@"底栏图标", @[
            DKRow(DKKeyTabBarStyle, @"ic_module_outlined_20"),
            DKRow(DKKeyPlusStyle, @"ic_cameralogo_outlined_20"),
            DKPage(@"修改底栏文字", @"ic_text_outlined_20", @[
                DKSectionWithFooter(@"底栏文字", @"留空为抖音默认文字，最多 6 个汉字。首页、朋友、消息、我的四项在 DYYY「标题自定义」里设置，这里只补商城。", @[
                    DKRow(DKKeyTabTitleMall, @"ic_text_outlined_20"),
                ]),
            ]),
        ]),
        DKSection(@"互动按钮", @[
            DKPage(@"互动按钮位置与显示", @"ic_squaresplit_outlined_20", @[
                DKSection(@"位置", @[
                    DKRow(DKKeyInteractionOffset, @"ic_doublearrowup_outlined_20"),
                ]),
                DKSection(@"显示方式", @[
                    DKRow(DKKeyInteractionDisplay, @"ic_module_outlined_20"),
                    DKRow(DKKeyAvatarDisplay, @"ic_user_outlined_20"),
                    DKRow(DKKeyMusicDisplay, @"ic_quaver_outlined_20"),
                    DKRow(DKKeyFollowButtonDisplay, @"ic_userplus_outlined_20"),
                ]),
            ]),
        ]),
    ]);

    DKSettingsPage *glass = [[DKSettingsPage alloc] initWithTitle:@"液态玻璃 (iOS26+)"
                                                             icon:@"ic_rectangleonrectangleup_outlined_20"
                                                       identifier:DKKeySettingsPageGlass
                                                         sections:@[
        DKSection(@"顶栏", @[
            DKRow(DKKeyTopBarGlass, @"ic_module_outlined_20"),
            DKRow(DKKeyTopBarGlassHeight, @"ic_zoomout_outlined_20"),
            DKRow(DKKeyTopBarGlassLength, @"ic_zoomoutrectangle_outlined"),
        ]),
        DKSection(@"底栏", @[
            DKRow(DKKeyGlassTabBar, @"ic_module_outlined_20"),
            DKRow(DKKeyGlassTabBarCapsuleHeight, @"ic_zoomout_outlined_20"),
            DKRow(DKKeyGlassTabBarCapsuleLength, @"ic_zoomoutrectangle_outlined"),
            DKRow(DKKeyGlassTabBarPlusSize, @"ic_camera_outlined"),
            DKRow(DKKeyGlassTabBarCollapse, @"ic_squaresplit_outlined_20"),
            DKRow(DKKeyGlassTabBarCollapseHideDot, @"ic_bellslash_outlined"),
            DKRow(DKKeyGlassTabBarPadPosition, @"ic_squaresplit_outlined_20"),
        ]),
        DKSection(@"音频可视化", @[
            DKRow(DKKeyAudioVizPosition, @"ic_playbackquaver_outlined"),
            DKRow(DKKeyAudioVizStyle, @"ic_squaretriangle_outlined_20"),
        ]),
        DKSection(@"评论区", @[
            DKRow(DKKeyCommentGlass, @"ic_comment_outlined_20"),
        ]),
        DKSection(@"分享面板", @[
            DKRow(DKKeySharePanelGlass, @"ic_share_outlined"),
        ]),
        DKSection(@"聊天页", @[
            DKRow(DKKeyChatInputGlass, @"ic_msg_outlined_20"),
            DKNotedPage(@"聊天页顶栏自定义", @"ic_rectangleportraitmagic_outlined_20", DKKeyChatTopCustomPage,
                        @"调整聊天页顶栏的模糊效果与头像信息排列，需先开启「聊天页液态玻璃」。", @[
                DKSection(@"模糊", @[
                    DKRow(DKKeyChatTopBlur, @"ic_rectangleportraitwater_outlined_20"),
                ]),
                DKSection(@"头像与信息", @[
                    DKRow(DKKeyChatTopCenter, @"ic_personcircle_outlined"),
                    DKRow(DKKeyChatTopStreakPosition, @"ic_fire_outlined_20"),
                    DKRow(DKKeyChatTopOnlinePosition, @"ic_user_outlined_20"),
                ]),
            ]),
        ]),
        DKSection(@"图文详情页", @[
            DKRow(DKKeyNoteDetailGlass, @"ic_image_outlined_20"),
        ]),
        DKSection(@"听抖音", @[
            DKRow(DKKeyListenFeedGlass, @"ic_playbackquaver_outlined"),
        ]),
        DKSection(@"长按菜单", @[
            DKRow(DKKeyFeedMenuGlass, @"ic_squaresplit_outlined_20"),
        ]),
        DKSection(@"应用内通知", @[
            DKRow(DKKeyInnerNotiGlass, @"ic_msg_outlined_20"),
            DKRow(DKKeyInnerNotiCorner, @"ic_circletop_outlined"),
            DKRow(DKKeyTipsGlass, @"ic_msg_outlined_20"),
            DKRow(DKKeyMediaSaveGlass, @"ic_boxarrowdown_outlined"),
        ]),
    ]];

    // 合包去重：视频全屏 / 进度常显 / 进度已播放 / 进度时间样式 / 屏蔽正在播放，与 DYYY「隐藏视频进度」
    // 「显示进度时长」「进度时长样式」重复；双击评论、长按复制昵称、长按复制文案、复制评论去昵称，
    // 与 DYYY「启用双击打开评论」「长按简介复制简介」「长按文案复制文案」「复制评论移除昵称」重复；
    // 发布地区、文字颜色、国外解析，与 DYYY「时间属地显示」「属地标签颜色」「属地随机渐变」「国外解析账号」重复。
    // 以上行与子页已删除，只保留 DYYY 没有的：显示具体发布时间、主页作品发布时间与地区。
    DKSettingsPage *enhance = DKPage(@"发布时间与地区", @"ic_clock_outlined_20", @[
        DKSectionWithFooter(@"显示", @"发布时间只在作品详情页显示；主页两项作用于主页三列封面与双列卡片。", @[
            DKRow(DKKeyPublishTimeEnabled, @"ic_clock_outlined_20"),
            DKRow(DKKeyProfilePublishTime, @"ic_clock_outlined_20"),
            DKRow(DKKeyProfilePublishLocation, @"ic_location_outlined_20"),
        ]),
    ]);

    // 合包去重：「媒体保存」整页 12 项与 DYYY「媒体保存」12 项一一对应，整页已删除。

    // 合包去重：低赞 / 最低赞数 / 推荐直播 / 推荐音乐 / 推荐图文 / 广告，与 DYYY 过滤与屏蔽重复，已删除。
    DKSettingsPage *filter = DKPage(@"内容过滤", @"ic_funnel_outlined_20", @[
        DKSection(@"首页推荐", @[
            DKRow(DKKeyFilterRecommendedMerchantNote, @"ic_location_outlined_20"),
        ]),
        DKSection(@"特殊卡片", @[
            DKRow(DKKeyFilterRecommendedSpecialCard, @"ic_squaresplit_outlined_20"),
            DKRow(DKKeyFilterRecommendedHotspot, @"ic_fire_outlined_20"),
            DKRow(DKKeyFilterRecommendedCreation, @"ic_cameralogo_outlined_20"),
            DKRow(DKKeyFilterRecommendedEcommerce, @"ic_bag_outlined_20"),
            DKRow(DKKeyFilterRecommendedGame, @"ic_squaretriangle_outlined_20"),
            DKRow(DKKeyFilterRecommendedSocial, @"ic_userplus_outlined_20"),
            DKRow(DKKeyFilterRecommendedInterest, @"ic_star_outlined_20"),
            DKRow(DKKeyFilterRecommendedMicroApp, @"ic_module_outlined_20"),
        ]),
    ]);

    DKSettingsPage *tools = DKPage(@"插件工具", @"ic_gearsimplify_outlined_20", @[
        DKSection(@"快捷入口", @[
            DKRow(DKKeyProfileSettingsEntry, @"ic_gearsimplify_outlined_20"),
            DKRow(DKKeyProfileSettingsEntryPosition, @"ic_location_outlined_20"),
            DKRow(DKKeyProfileSettingsEntryName, @"ic_text_outlined_20"),
        ]),
        DKSection(@"调试", @[
            DKRow(DKKeyDebugInspectorEnabled, @"ic_videosearch_outlined_20"),
        ]),
        DKSection(@"高级", @[
            DKRow(DKKeyAdjustRangeExtended, @"ic_fullscreen_outlined_16"),
        ]),
    ]);

    DKSettingsPage *backup = DKPage(@"备份工具", @"ic_memorycard_outlined_20", @[
        DKSectionWithFooter(@"备份与恢复",
            @"备份所有设置和自定义拍摄图标。卸载抖音后插件设置会一起清空，请把备份存到「文件」App 或其他设备。", @[
            DKRow(DKKeyBackupExport, @"ic_phonearrowup_outlined_20"),
            DKRow(DKKeyBackupRestore, @"ic_circlearrowin_outlined_20"),
            DKRow(DKKeyBackupUndo, @"ic_arrowcircleleft_outlined_16"),
        ]),
        DKSectionWithFooter(@"重置", @"所有设置回到默认，自定义图标一起清除；重置前会自动快照，可以撤销。", @[
            DKRow(DKKeyBackupReset, @"ic_trash_outlined_20"),
        ]),
    ]);

    return @[
        DKSection(@"功能", @[ interface, appearance, glass, enhance, filter ]),
        [[DKSettingsSection alloc] initWithHeader:@"DYKiller" footer:kDKDisclaimer
                                             rows:@[ tools, backup ]],
    ];
}

NSArray<DKSettingsSection *> *DKSettingsLayoutMain(void) {
    static NSArray<DKSettingsSection *> *main;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ main = DKBuildMain(); });
    return main;
}

@interface DKSettingsLayoutEntry : NSObject
@property (nonatomic, copy) NSString *key;
@property (nonatomic, copy) NSString *pageTitle;
@property (nonatomic, copy) NSString *icon;
@end

@implementation DKSettingsLayoutEntry
@end

static void DKCollectEntries(NSArray<DKSettingsSection *> *sections, NSString *pageTitle,
                             NSMutableArray<DKSettingsLayoutEntry *> *entries) {
    for (DKSettingsSection *section in sections) {
        for (id row in section.rows) {
            if ([row isKindOfClass:DKSettingsRow.class]) {
                DKSettingsLayoutEntry *entry = [[DKSettingsLayoutEntry alloc] init];
                entry.key = ((DKSettingsRow *)row).key;
                entry.pageTitle = pageTitle;
                entry.icon = ((DKSettingsRow *)row).icon;
                [entries addObject:entry];
            } else if ([row isKindOfClass:DKSettingsPage.class]) {
                DKCollectEntries(((DKSettingsPage *)row).sections, ((DKSettingsPage *)row).title, entries);
            }
        }
    }
}

static NSArray<DKSettingsLayoutEntry *> *DKLayoutEntries(void) {
    static NSArray<DKSettingsLayoutEntry *> *entries;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        NSMutableArray<DKSettingsLayoutEntry *> *list = [NSMutableArray array];
        DKCollectEntries(DKSettingsLayoutMain(), @"DYKiller", list);
        entries = [list copy];
    });
    return entries;
}

static DKSettingsLayoutEntry *DKLayoutEntry(NSString *key) {
    static NSDictionary<NSString *, DKSettingsLayoutEntry *> *byKey;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        NSMutableDictionary *map = [NSMutableDictionary dictionary];
        for (DKSettingsLayoutEntry *entry in DKLayoutEntries()) {
            if (!map[entry.key]) map[entry.key] = entry;
        }
        byKey = [map copy];
    });
    return key ? byKey[key] : nil;
}

NSArray<NSString *> *DKSettingsLayoutOrderedKeys(void) {
    return [DKLayoutEntries() valueForKey:@"key"];
}

NSSet<NSString *> *DKSettingsLayoutKeys(void) {
    static NSSet<NSString *> *keys;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ keys = [NSSet setWithArray:DKSettingsLayoutOrderedKeys()]; });
    return keys;
}

NSString *DKSettingsLayoutPageTitle(NSString *key) {
    return DKLayoutEntry(key).pageTitle;
}

NSString *DKSettingsLayoutIcon(NSString *key) {
    return DKLayoutEntry(key).icon;
}

NSArray<NSString *> *DKSettingsLayoutRequires(NSString *key) {
    static NSDictionary<NSString *, NSArray<NSString *> *> *requires;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        requires = @{
            DKKeyTopBarGlassHeight:      @[ DKKeyTopBarGlass ],
            DKKeyTopBarGlassLength:      @[ DKKeyTopBarGlass ],
            DKKeyAudioVizPosition:       @[ DKKeyGlassTabBar ],
            DKKeyGlassTabBarPadPosition: @[ DKKeyGlassTabBar ],
            DKKeyGlassTabBarCapsuleHeight: @[ DKKeyGlassTabBar ],
            DKKeyGlassTabBarCapsuleLength: @[ DKKeyGlassTabBar ],
            DKKeyGlassTabBarPlusSize:    @[ DKKeyGlassTabBar ],
            DKKeyGlassTabBarCollapse:    @[ DKKeyGlassTabBar ],
            DKKeyGlassTabBarCollapseHideDot: @[ DKKeyGlassTabBarCollapse ],
            DKKeyAudioVizStyle:          @[ DKKeyAudioVizPosition ],
            DKKeyInnerNotiCorner:        @[ DKKeyInnerNotiGlass ],
            DKKeyChatTopCustomPage:      @[ DKKeyChatInputGlass ],
            DKKeyChatTopBlur:            @[ DKKeyChatInputGlass ],
            DKKeyChatTopCenter:          @[ DKKeyChatInputGlass ],
            DKKeyChatTopStreakPosition:  @[ DKKeyChatTopCenter ],
            DKKeyChatTopOnlinePosition:  @[ DKKeyChatTopCenter ],
            DKKeyMinimumLikes:           @[ DKKeyFilterLowLikes ],
            DKKeyProfileSettingsEntryPosition: @[ DKKeyProfileSettingsEntry ],
            DKKeyProfileSettingsEntryName: @[ DKKeyProfileSettingsEntry ],
            DKKeyDanmakuColorMode: @[ DKKeyDanmakuColorEnabled ],
            DKKeyDanmakuFixedColor: @[ DKKeyDanmakuColorEnabled ],
            DKKeyDanmakuHexColor: @[ DKKeyDanmakuColorEnabled ],
            DKKeyDanmakuGradientColors: @[ DKKeyDanmakuColorEnabled ],
            DKKeyPublishTimeColorMode: @[ DKKeyPublishTimeColorEnabled ],
            DKKeyPublishTimeFixedColor: @[ DKKeyPublishTimeColorEnabled ],
            DKKeyPublishTimeHexColor: @[ DKKeyPublishTimeColorEnabled ],
            DKKeyPublishTimeGradientColors: @[ DKKeyPublishTimeColorEnabled ],
            DKKeyPublishLocationColorMode: @[ DKKeyPublishLocationColorEnabled ],
            DKKeyPublishLocationFixedColor: @[ DKKeyPublishLocationColorEnabled ],
            DKKeyPublishLocationHexColor: @[ DKKeyPublishLocationColorEnabled ],
            DKKeyPublishLocationGradientColors: @[ DKKeyPublishLocationColorEnabled ],
        };
    });
    return (key ? requires[key] : nil) ?: @[];
}

NSArray<NSString *> *DKSettingsLayoutRequiresAny(NSString *key) {
    static NSDictionary<NSString *, NSArray<NSString *> *> *requires;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        requires = @{
            DKKeyPublishTextColors: @[ DKKeyPublishTimeEnabled, DKKeyPublishLocationEnabled ],
            DKKeyGeoNamesUsername: @[ DKKeyPublishLocationEnabled, DKKeyProfilePublishLocation ],
        };
    });
    return (key ? requires[key] : nil) ?: @[];
}

static DKSettingsBlocker *DKBlockOn(NSString *key, NSString *reason) {
    return [[DKSettingsBlocker alloc] initWithKey:key match:DKSettingsBlockerWhenOn value:0 reason:reason];
}

static DKSettingsBlocker *DKBlockEqual(NSString *key, NSInteger value, NSString *reason) {
    return [[DKSettingsBlocker alloc] initWithKey:key match:DKSettingsBlockerWhenEqual value:value reason:reason];
}

static DKSettingsBlocker *DKBlockNotEqual(NSString *key, NSInteger value, NSString *reason) {
    return [[DKSettingsBlocker alloc] initWithKey:key match:DKSettingsBlockerWhenNotEqual value:value reason:reason];
}

// 总开关：开启时子项锁定并按 shown 显示（子项的生效值由功能按总开关计算）。
static DKSettingsBlocker *DKBlockOnShowing(NSString *key, NSInteger shown, NSString *reason) {
    return [[DKSettingsBlocker alloc] initWithKey:key match:DKSettingsBlockerWhenOn value:0
                                           reason:reason shownValue:@(shown)];
}

static void DKAddMasterBlockers(NSMutableDictionary *table, NSString *master, NSArray<NSString *> *children,
                                NSInteger shown, NSString *reason) {
    for (NSString *child in children) {
        NSArray *existing = table[child] ?: @[];
        table[child] = [existing arrayByAddingObject:DKBlockOnShowing(master, shown, reason)];
    }
}

// 底栏文字：「单图标」不显示文字；该项被「移除底栏项目」移除时也无处显示。
static NSArray<DKSettingsBlocker *> *DKTitleBlockers(NSString *removalKey) {
    NSMutableArray<DKSettingsBlocker *> *list = [NSMutableArray arrayWithObject:
        DKBlockEqual(DKKeyTabBarStyle, 1, @"「单图标」样式不显示文字")];
    if (removalKey) [list addObject:DKBlockOn(removalKey, @"该项已在「移除底栏项目」中移除")];
    return list;
}

NSArray<DKSettingsBlocker *> *DKSettingsLayoutBlockers(NSString *key) {
    NSString *master = ([key hasPrefix:DKKeyPlaybackAnchorModePrefix]
        || [DKPlaybackCatalogLegacyKeys(DKPlaybackCatalogAnchors) containsObject:key]) ? DKKeyPlaybackAllAnchorsMode
        : ([key hasPrefix:DKKeyPlaybackBottomBarModePrefix]
        || [DKPlaybackCatalogLegacyKeys(DKPlaybackCatalogBottomBars) containsObject:key]) ? DKKeyPlaybackAllBottomBarsMode : nil;
    if (master) {
        NSString *title = [master isEqualToString:DKKeyPlaybackAllAnchorsMode] ? @"全部昵称上方标签" : @"全部底栏相关";
        return @[
            [[DKSettingsBlocker alloc] initWithKey:master match:DKSettingsBlockerWhenEqual value:1
                reason:[NSString stringWithFormat:@"已由「%@」统一隐藏", title] shownValue:@1],
            [[DKSettingsBlocker alloc] initWithKey:master match:DKSettingsBlockerWhenEqual value:2
                reason:[NSString stringWithFormat:@"已由「%@」统一移除", title] shownValue:@2],
        ];
    }

    static NSDictionary<NSString *, NSArray<DKSettingsBlocker *> *> *blockers;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        NSString *removedPlus = @"拍摄按钮已在「移除底栏项目」中移除";
        NSMutableDictionary *table = [NSMutableDictionary dictionary];
        [table addEntriesFromDictionary:@{
            DKKeySearchRemoveRankFooter: @[ DKBlockOn(DKKeySearchRemoveAllRanks, @"已移除全部榜单") ],
            DKKeyPlaybackBottomBarTransparent: @[ DKBlockNotEqual(DKKeyPlaybackAllBottomBarsMode, 0, @"已由「全部底栏相关」统一隐藏或移除") ],
            DKKeyFeedMenu: @[ DKBlockOn(DKKeyFeedMenuNoPanel, @"已开启「长按不弹出长按面板」") ],
            DKKeyPlusStyle: @[ DKBlockOn(DKKeyHidePlusButton, removedPlus) ],
            DKKeyPlusIcon: @[ DKBlockNotEqual(DKKeyPlusStyle, 3, @"需先在「拍摄按钮」中选择「自定义图片」"),
                              DKBlockOn(DKKeyHidePlusButton, removedPlus) ],
            DKKeyGlassTabBarPlusSize: @[ DKBlockOn(DKKeyHidePlusButton, removedPlus) ],
            DKKeyTabTitleHome: DKTitleBlockers(nil),
            DKKeyTabTitleFriends: DKTitleBlockers([DKKeyBottomBarHidePrefix stringByAppendingString:@"homepage_familiar"]),
            DKKeyTabTitleMall: DKTitleBlockers([DKKeyBottomBarHidePrefix stringByAppendingString:@"homepage_mall"]),
            DKKeyTabTitleNotification: DKTitleBlockers([DKKeyBottomBarHidePrefix stringByAppendingString:@"homepage_notification"]),
            DKKeyTabTitleProfile: DKTitleBlockers([DKKeyBottomBarHidePrefix stringByAppendingString:@"homepage_profile"]),
            DKKeyChatTopOnlinePosition: @[ DKBlockOn(DKKeyChatRemoveOnline, @"在线状态已在「消息页精简」中移除") ],
            DKKeyChatGroupZoneNoAutoExpand: @[ DKBlockOn(DKKeyChatRemoveMenu, @"群功能栏已在「移除菜单按钮」中移除") ],
            DKKeyDanmakuFixedColor: @[ DKBlockNotEqual(DKKeyDanmakuColorMode, 0, @"当前颜色模式不是「固定颜色」") ],
            DKKeyDanmakuHexColor: @[ DKBlockNotEqual(DKKeyDanmakuColorMode, 0, @"当前颜色模式不是「固定颜色」") ],
            DKKeyDanmakuGradientColors: @[ DKBlockNotEqual(DKKeyDanmakuColorMode, 4, @"当前颜色模式不是「自定义渐变」") ],
            DKKeyPublishTimeFixedColor: @[ DKBlockNotEqual(DKKeyPublishTimeColorMode, 0, @"当前颜色模式不是「固定颜色」") ],
            DKKeyPublishTimeHexColor: @[ DKBlockNotEqual(DKKeyPublishTimeColorMode, 0, @"当前颜色模式不是「固定颜色」") ],
            DKKeyPublishTimeGradientColors: @[ DKBlockNotEqual(DKKeyPublishTimeColorMode, 4, @"当前颜色模式不是「自定义渐变」") ],
            DKKeyPublishLocationFixedColor: @[ DKBlockNotEqual(DKKeyPublishLocationColorMode, 0, @"当前颜色模式不是「固定颜色」") ],
            DKKeyPublishLocationHexColor: @[ DKBlockNotEqual(DKKeyPublishLocationColorMode, 0, @"当前颜色模式不是「固定颜色」") ],
            DKKeyPublishLocationGradientColors: @[ DKBlockNotEqual(DKKeyPublishLocationColorMode, 4, @"当前颜色模式不是「自定义渐变」") ],
        }];
        DKAddMasterBlockers(table, DKKeyFilterRecommendedSpecialCard, @[
            DKKeyFilterRecommendedHotspot, DKKeyFilterRecommendedCreation, DKKeyFilterRecommendedEcommerce,
            DKKeyFilterRecommendedGame, DKKeyFilterRecommendedSocial, DKKeyFilterRecommendedInterest,
            DKKeyFilterRecommendedMicroApp,
        ], 1, @"已由「推荐过滤特殊卡片」统一开启");
        DKAddMasterBlockers(table, DKKeyCommentRemoveAllTopTags, @[
            DKKeyCommentSearchAnchorMode, DKKeyCommentLunaAnchorMode, DKKeyCommentLocationMode,
            DKKeyCommentGameAnchorMode, DKKeyCommentSeriesAnchorMode, DKKeyCommentDramaAnchorMode,
        ], 2, @"已由「移除全部评论区顶部标签」统一移除");
        DKAddMasterBlockers(table, DKKeyCommentRemoveAllTabs, @[
            DKKeyCommentAIParseMode, DKKeyCommentPlayerDiscussionMode, DKKeyCommentStoreReviewMode,
            DKKeyCommentDramaReviewMode,
        ], 2, @"已由「移除全部评论区分页」统一移除");
        blockers = [table copy];
    });
    return (key ? blockers[key] : nil) ?: @[];
}
