import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mindloop_ai/screens/analogies_maker_screen.dart';
import 'package:mindloop_ai/screens/audio_lesson_screen.dart';
import 'package:mindloop_ai/screens/business_simulation_screen.dart';
import 'package:mindloop_ai/screens/challenge_builder_screen.dart';
import 'package:mindloop_ai/screens/community_marketplace_screen.dart';
import 'package:mindloop_ai/screens/completion_reward_screen.dart';
import 'package:mindloop_ai/screens/course_generation/course_generation_eight_screen.dart';
import 'package:mindloop_ai/screens/course_generation/course_generation_five_screen.dart';
import 'package:mindloop_ai/screens/course_generation/course_generation_four_screen.dart';
import 'package:mindloop_ai/screens/course_generation/course_generation_nine_screen.dart';
import 'package:mindloop_ai/screens/course_generation/course_generation_one_screen.dart';
import 'package:mindloop_ai/screens/course_generation/course_generation_seven_screen.dart';
import 'package:mindloop_ai/screens/course_generation/course_generation_six_screen.dart';
import 'package:mindloop_ai/screens/course_generation/course_generation_ten_screen.dart';
import 'package:mindloop_ai/screens/course_generation/course_generation_three_screen.dart';
import 'package:mindloop_ai/screens/course_generation/course_generation_two_screen.dart';
import 'package:mindloop_ai/screens/daily_goals_screen.dart';
import 'package:mindloop_ai/screens/fillintheblanks_screen.dart';
import 'package:mindloop_ai/screens/flowcharts_screen.dart';
import 'package:mindloop_ai/screens/group_study_rooms_screen.dart';
import 'package:mindloop_ai/screens/infographic_screen.dart';
import 'package:mindloop_ai/screens/knowledge_web_screen.dart';
import 'package:mindloop_ai/screens/leader_board_challenges_screen.dart';
import 'package:mindloop_ai/screens/learn_by_doing_main_hub_screen.dart';
import 'package:mindloop_ai/screens/learning_playlist_screen.dart';
import 'package:mindloop_ai/screens/learning_song_generator_screen.dart';
import 'package:mindloop_ai/screens/learningpath_worldmap_layout_screen.dart';
import 'package:mindloop_ai/screens/life_skills_practice_screen.dart';
import 'package:mindloop_ai/screens/matching_games_screen.dart';
import 'package:mindloop_ai/screens/math_sandbox_screen.dart';
import 'package:mindloop_ai/screens/mindmap_screen.dart';
import 'package:mindloop_ai/screens/mini_project_screen.dart';
import 'package:mindloop_ai/screens/mynotebook_screen.dart';
import 'package:mindloop_ai/screens/mystery_chests_screen.dart';
import 'package:mindloop_ai/screens/peer_challenge_screen.dart';
import 'package:mindloop_ai/screens/personalized_loopy_screen.dart';
import 'package:mindloop_ai/screens/problemoftheday_screen.dart';
import 'package:mindloop_ai/screens/real_life_example_screen.dart';
import 'package:mindloop_ai/screens/review_queue_screen.dart';
import 'package:mindloop_ai/screens/roleplay_debate_screen.dart';
import 'package:mindloop_ai/screens/science_simulation_screen.dart';
import 'package:mindloop_ai/screens/smart_summarizer_screen.dart';
import 'package:mindloop_ai/screens/achievements_screen.dart';
import 'package:mindloop_ai/screens/analytics_screen.dart';
import 'package:mindloop_ai/screens/case_study_screen.dart';
import 'package:mindloop_ai/screens/dialogue_podcast_screen.dart';
import 'package:mindloop_ai/screens/coding_simulation_screen.dart';
import 'package:mindloop_ai/screens/confirmcoursegenerated_screen.dart';
import 'package:mindloop_ai/screens/continue_learning_screen.dart';
import 'package:mindloop_ai/screens/flashcards_screen.dart';
import 'package:mindloop_ai/screens/flashcards_two_screen.dart';
import 'package:mindloop_ai/screens/friends_screen.dart';
import 'package:mindloop_ai/screens/home_screen.dart';
import 'package:mindloop_ai/screens/language_roleplay_screen.dart';
import 'package:mindloop_ai/screens/leaderboard_screen.dart';
import 'package:mindloop_ai/screens/learningpath_screen.dart';
import 'package:mindloop_ai/screens/lessons_screen.dart';
import 'package:mindloop_ai/screens/login_screen.dart';
import 'package:mindloop_ai/screens/loopy_assistant_screen.dart';
import 'package:mindloop_ai/screens/loopy_assistant_voice_screen.dart';
import 'package:mindloop_ai/screens/onboarding_screen.dart';
import 'package:mindloop_ai/screens/placement_questions2_screen.dart';
import 'package:mindloop_ai/screens/placement_questions3_screen.dart';
import 'package:mindloop_ai/screens/placement_questions4_screen.dart';
import 'package:mindloop_ai/screens/placement_questions_screen.dart';
import 'package:mindloop_ai/screens/placement_screen.dart';
import 'package:mindloop_ai/screens/pronunciation_practice_screen.dart';
import 'package:mindloop_ai/screens/quiz_short_answer_screen.dart';
import 'package:mindloop_ai/screens/quiz_true_false_screen.dart';
import 'package:mindloop_ai/screens/quiz_mcqs_screen.dart';
import 'package:mindloop_ai/screens/real_life_simulation_screen.dart';
import 'package:mindloop_ai/screens/roleplay_inteview_screen.dart';
import 'package:mindloop_ai/screens/settings_screen.dart';
import 'package:mindloop_ai/screens/social_community_screen.dart';
import 'package:mindloop_ai/screens/speech_to_text_learning_screen.dart';
import 'package:mindloop_ai/screens/step_by_step_solver_screen.dart';
import 'package:mindloop_ai/screens/story_mode_screen.dart';
import 'package:mindloop_ai/screens/study_journal_prompts_screen.dart';
import 'package:mindloop_ai/screens/success_screen.dart';
import 'package:mindloop_ai/screens/teach_back_mode_ans_screen.dart';
import 'package:mindloop_ai/screens/teach_back_mode_screen.dart';
import 'package:mindloop_ai/screens/timed_challenge_screen.dart';
import 'package:mindloop_ai/screens/timeline_history_screen.dart';
import 'package:mindloop_ai/screens/tools_screen.dart';
import 'package:mindloop_ai/screens/video_lesson_screen.dart';
import 'package:mindloop_ai/screens/xp_quest_screen.dart';
import 'firebase_options.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'constants/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MindLoop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.signup: (context) => const SignupScreen(),
        AppRoutes.onboarding: (context) => const OnboardingScreen(),
        AppRoutes.placement: (context) => const PlacementScreen(),
        AppRoutes.placement_question: (context) => const PlacementQuestionsScreen(),
        AppRoutes.placement_question2: (context) => const PlacementQuestions2Screen(),
        AppRoutes.placement_question3: (context) => const PlacementQuestions3Screen(),
        AppRoutes.placement_question4: (context) => const PlacementQuestions4Screen(),
        AppRoutes.success: (context) => const SuccessScreen(),
        AppRoutes.confirmationcoursegenerated: (context) => const ConfirmationCourseGeneratedScreen(),
        AppRoutes.continuelearning: (context) => const ContinueLearningScreen(),
        AppRoutes.languageRolePlay: (context) => const LanguageRolePlayScreen(),
        AppRoutes.home: (context) => HomeScreen(),
        AppRoutes.lessons: (context) => LeaderBoardScreen(),
        AppRoutes.wins: (context) => LeaderBoardScreen(),
        AppRoutes.analytics: (context) => AnalyticsScreen(),
        AppRoutes.settings: (context) => SettingsScreen(),
        AppRoutes.achievements: (context) => AchievementsScreen(),
        AppRoutes.friends: (context) => FindFriendsScreen(),
        AppRoutes.videolesson: (context) => VideoLessonScreen(),
        AppRoutes.audiolesson: (context) => AudioLessonScreen(),
        AppRoutes.mindmap: (context) => MindMapScreen(),
        AppRoutes.personalizedloopy: (context) => ChooseAvatarScreen(),
        AppRoutes.analogiesmaker: (context) => AnalogiesMakerScreen(),
        AppRoutes.problemoftheday: (context) => ProblemOfTheDayScreen(),
        AppRoutes.challengebuilder: (context) => ChallengeBuilderScreen(),
        AppRoutes.infographic: (context) => InfographicScreen(),
        AppRoutes.mathsandbox: (context) => MathSandboxScreen(),
        AppRoutes.lifeskillspractice: (context) => LifeSkillsPracticeScreen(),
        AppRoutes.businesssimulation: (context) => BusinessSimulationScreen(),
        AppRoutes.timelinehistory: (context) => TimelineHistoryScreen(),
        AppRoutes.miniproject: (context) => MiniProjectScreen(),
        AppRoutes.timedchallenge: (context) => TimedChallengeScreen(),
        AppRoutes.fillintheblanks: (context) => FillintheblanksScreen(),
        AppRoutes.flowcharts: (context) => FlowchartsScreen(),
        AppRoutes.matchinggames: (context) => MatchingGameScreen(),
        AppRoutes.knowledgeweb: (context) => KnowledgeWebScreen(),
        AppRoutes.mynotebook: (context) => NotebookScreen(),
        AppRoutes.dailygoals: (context) => DailyGoalsScreen(),
        AppRoutes.studyjournalprompts: (context) => StudyJournalPromptsScreen(),
        AppRoutes.leaderboardchallenges: (context) => LeaderBoardChallengesScreen(),
        AppRoutes.groupstudyrooms: (context) => GroupStudyRoomsScreen(),
        AppRoutes.communitymarketplace: (context) => CommunityMarketplaceScreen(),
        AppRoutes.learningplaylist: (context) => LearningPlaylistScreen(),
        AppRoutes.completionreward: (context) => CompletionRewardScreen(),
        AppRoutes.learningsonggenerator : (context) => LearningSongGeneratorScreen(),
        AppRoutes.tools: (context) => ToolsScreen(),
        AppRoutes.learningpathworldmaplayout: (context) => LearningpathWorldmapLayoutScreen(),
        AppRoutes.reallifeexample: (context) => RealWorldApplicationScreen(),
        AppRoutes.socialandcommunity: (context) => SocialCommunityScreen(),
        AppRoutes.loopyassistant: (context) => LoopyAssistantScreen(),
        AppRoutes.loopyassistantvoice: (context) => LoopyAssistantVoiceScreen(),
        AppRoutes.quizmcqs: (context) => QuizMcqsScreen(),
        AppRoutes.quizshortanswer: (context) => QuizShortAnswerScreen(),
        AppRoutes.flashcardstwo: (context) => FlashcardsTwoScreen(),
        AppRoutes.codingSimulation: (context) => CodingSimulationsScreen(),
        AppRoutes.dialoguepodcast: (context) => DialoguePodcastScreen(),
        AppRoutes.flashcards: (context) => FlashCardsScreen(),
        AppRoutes.pronunciationpractice: (context) => PronunciationPracticeScreen(),
        AppRoutes.speechtotext: (context) => SpeechToTextLearningScreen(),
        AppRoutes.roleplayinterview: (context) => RoleplayInterviewScreen(),
        AppRoutes.teachbackmode: (context) => TeachBackModeScreen(),
        AppRoutes.teachbackmodeans: (context) => TeachBackModeAnsScreen(),
        AppRoutes.casestudy: (context) => CaseStudyScreen(),
        AppRoutes.reallifesimulation: (context) => RealLifeSimulationScreen(),
        AppRoutes.smartsummarizer: (context) => SmartSummarizerScreen(),
        AppRoutes.storymode: (context) => StoryModeScreen(),
        AppRoutes.lessonscreen: (context) => LessonScreen(),
        AppRoutes.stepbystepsolver: (context) => StepByStepSolverScreen(),
        AppRoutes.quiztruefalse: (context) => QuizTrueFalseScreen(),
        AppRoutes.interviewdebate: (context) => RoleplayDebateScreen(),
        AppRoutes.peerchallenge: (context) => PeerChallengeScreen(),
        AppRoutes.mysterychest: (context) => MysteryChestsScreen(),
        AppRoutes.xpquest: (context) => XPQuestsScreen(),
        AppRoutes.reviewqueue: (context) => ReviewQueueScreen(),
        AppRoutes.learnbydoingmainhub: (context) => LearnByDoingMainHubScreen(),
        AppRoutes.sciencesimulation: (context) => ScienceSimulationScreen(),
        AppRoutes.coursegen01: (context) => CourseGenerationOneScreen(),
        AppRoutes.coursegen02: (context) => CourseGenerationTwoScreen(),
        AppRoutes.coursegen03: (context) => CourseGenerationThreeScreen(),
        AppRoutes.coursegen04: (context) => CourseGenerationFourScreen(),
        AppRoutes.coursegen05: (context) => CourseGenerationFiveScreen(),
        AppRoutes.coursegen06: (context) => CourseGenerationSixScreen(),
        AppRoutes.coursegen07: (context) => CourseGenerationSevenScreen(),
        AppRoutes.coursegen08: (context) => CourseGenerationEightScreen(),
        AppRoutes.coursegen09: (context) => CourseGenerationNineScreen(),
        AppRoutes.coursegen10: (context) => CourseGenerationTenScreen(),
      },
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) =>
              const SmartSummarizerScreen(),
        );
      },
    );
  }
}
