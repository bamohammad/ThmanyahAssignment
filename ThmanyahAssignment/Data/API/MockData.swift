//
//  MockData.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import Foundation

struct MockData {
    
    static let realAPIResponse = """
    {
        "sections": [
            {
                "name": "Top Podcasts",
                "type": "square",
                "content_type": "podcast",
                "order": 1,
                "content": [
                    {
                        "podcast_id": "1612459752",
                        "name": "State of the World from NPR",
                        "description": "Immerse yourself in the most compelling and consequential stories from around the globe. The world is changing in big ways every day. <em>State of the World</em> from NPR takes you where the news is happening — and explains why it matters. With bureaus spanning the globe, NPR reporters bring you facts and context from the ground so you can cut through the noise of disinformation. NPR's <em>State of the World</em>, a human perspective on global stories in just a few minutes, every weekday. <em>State of the World </em>was previously <em>State of Ukraine. </em>You'll continue to hear Ukraine coverage here, along with other international stories.<br><br><em>Support NPR's reporting by subscribing to State of the World+ and unlock sponsor-free listening. Learn more at plus.npr.org/stateoftheworld</em>",
                        "avatar_url": "https://media.npr.org/assets/img/2023/10/11/stateofworld_sq-75fa8776ed49f02437f7283e25e054b9cc4db31c.jpg?s=1400&c=66&f=jpg",
                        "episode_count": 805,
                        "duration": 314674,
                        "language": "en",
                        "priority": 4,
                        "popularityScore": 9,
                        "score": 215.5864
                    },
                    {
                        "podcast_id": "1079968336",
                        "name": "The Big Listen",
                        "description": "\\n            There are tens of thousands of podcasts out there. So how do you know what to listen to? On <em>The Big Listen</em> — THE broadcast about podcasts from WAMU and NPR — host Lauren Ober introduces you to podcasts you might not have ever heard of, and gives you the inside scoop on shows you already love. Through interviews, listener recommendations, show snippets and more,<em>The Big Listen</em> helps you curate your perfect playlist.\\n        ",
                        "avatar_url": "https://media.npr.org/assets/img/2018/08/03/npr_tbl_podcasttile_sq-284e5618e2b2df0f3158b076d5bc44751e78e1b6.jpg?s=1400&c=66&f=jpg",
                        "episode_count": 90,
                        "duration": 266195,
                        "language": "en",
                        "priority": -1,
                        "popularityScore": 9,
                        "score": 199.52634
                    },
                    {
                        "podcast_id": "1503226625",
                        "name": "Consider This from NPR",
                        "description": "The hosts of NPR's All Things Considered help you make sense of a major news story and what it means for you, in 15 minutes. New episodes six days a week, Sunday through Friday.<br><br><em>Support NPR and get your news sponsor-free with Consider This+. Learn more at plus.npr.org/considerthis</em>",
                        "avatar_url": "https://media.npr.org/assets/img/2022/09/22/consider-this_tile_npr-network-01_sq-96ca581b062bc4641008f69cf1e071394ce4c611.jpg?s=1400&c=66&f=jpg",
                        "episode_count": 1423,
                        "duration": 1138158,
                        "language": "en",
                        "priority": 5,
                        "popularityScore": 9,
                        "score": 219.2822
                    }
                ]
            },
            {
                "name": "Trending Episodes",
                "type": "2_lines_grid",
                "content_type": "episode",
                "order": 2,
                "content": [
                    {
                        "podcastPopularityScore": 9,
                        "podcastPriority": 5,
                        "episode_id": "580ad31b-2bba-5981-877c-213cbbea6a7d",
                        "name": "NPR Politics Live From Cleveland",
                        "season_number": null,
                        "episode_type": "full",
                        "podcast_name": "The NPR Politics Podcast",
                        "author_name": "",
                        "description": "This is a special episode, recorded in front of a live audience at the Ohio Theatre at Playhouse Square in Cleveland on Friday, February 23. This episode: host/congressional reporter Scott Detrow, White House correspondent Tamara Keith, political reporter Asma Khalid and political editor Domenico Montanaro. Email the show at nprpolitics@npr.org. Find and support your local public radio station at npr.org/stations.<br/><br/>Learn more about sponsor message choices: <a href=\\"https://podcastchoices.com/adchoices\\">podcastchoices.com/adchoices</a><br/><br/><a href=\\"https://www.npr.org/about-npr/179878450/privacy-policy\\">NPR Privacy Policy</a>",
                        "number": null,
                        "duration": 1846,
                        "avatar_url": "https://media.npr.org/assets/img/2024/01/11/podcast-politics_2023_update1_sq-be7ef464dd058fe663d9e4cfe836fb9309ad0a4d.jpg?s=1400&c=66&f=jpg",
                        "separated_audio_url": "",
                        "audio_url": "https://chrt.fm/track/138C95/prfx.byspotify.com/e/play.podtrac.com/npr-510310/traffic.megaphone.fm/NPR5796415739.mp3?d=1846&e=588524475&t=podcast&p=510310",
                        "release_date": "2018-02-24T16:31:00.000Z",
                        "podcast_id": "1057255460",
                        "chapters": [],
                        "paid_is_early_access": false,
                        "paid_is_now_early_access": false,
                        "paid_is_exclusive": false,
                        "paid_transcript_url": null,
                        "free_transcript_url": null,
                        "paid_is_exclusive_partially": false,
                        "paid_exclusive_start_time": 0,
                        "paid_early_access_date": null,
                        "paid_early_access_audio_url": null,
                        "paid_exclusivity_type": null,
                        "score": 216.7661
                    },
                    {
                        "podcastPopularityScore": 11,
                        "podcastPriority": 1,
                        "episode_id": "b1e20dca-8ee6-5184-af3f-1e0000eda912",
                        "name": "NPR News: 05-21-2024 10AM EDT",
                        "season_number": null,
                        "episode_type": "full",
                        "podcast_name": "NPR News Now",
                        "author_name": "",
                        "description": "NPR News: 05-21-2024 10AM EDT<br/><br/>Learn more about sponsor message choices: <a href=\\"https://podcastchoices.com/adchoices\\">podcastchoices.com/adchoices</a><br/><br/><a href=\\"https://www.npr.org/about-npr/179878450/privacy-policy\\">NPR Privacy Policy</a>",
                        "number": null,
                        "duration": 300,
                        "avatar_url": "https://media.npr.org/assets/img/2023/03/01/npr-news-now_square.png?s=1400&c=66",
                        "separated_audio_url": "https://pub-7662547e64d14f4cbd999b0e42e8e636.r2.dev/separated-vocals/aebcf272-a3eb-5a92-be6d-c04bcefc97c9.mp3",
                        "audio_url": "https://chrt.fm/track/138C95/prfx.byspotify.com/e/play.podtrac.com/npr-500005/traffic.megaphone.fm/NPR8018982612.mp3?p=500005&e=nsv2-1716300000000-s1-long&d=300&t=podcast&size=5016923",
                        "release_date": "2024-05-21T14:00:00.000Z",
                        "podcast_id": "33223131",
                        "chapters": [],
                        "paid_is_early_access": false,
                        "paid_is_now_early_access": false,
                        "paid_is_exclusive": false,
                        "paid_transcript_url": null,
                        "free_transcript_url": null,
                        "paid_is_exclusive_partially": false,
                        "paid_exclusive_start_time": 0,
                        "paid_early_access_date": null,
                        "paid_early_access_audio_url": null,
                        "paid_exclusivity_type": null,
                        "score": 233.96535
                    }
                ]
            },
            {
                "name": "Bestselling Audiobooks",
                "type": "big_square",
                "content_type": "audio_book",
                "order": 3,
                "content": [
                    {
                        "audiobook_id": "audiobook_001",
                        "name": "The Art of War",
                        "author_name": "Sun Tzu",
                        "description": "An ancient military text on strategy and tactics.",
                        "avatar_url": "https://i.scdn.co/image/ab67616d00001e02ff9ca10b55ce82ae553c8228",
                        "duration": 36000,
                        "language": "en",
                        "release_date": "2023-01-10T08:00:00Z",
                        "score": 500
                    },
                    {
                        "audiobook_id": "audiobook_002",
                        "name": "1984",
                        "author_name": "George Orwell",
                        "description": "A dystopian social science fiction novel and cautionary tale.",
                        "avatar_url": "https://i.scdn.co/image/ab67616d00001e02ff9ca10b55ce82ae553c8229",
                        "duration": 43200,
                        "language": "en",
                        "release_date": "2023-02-15T08:00:00Z",
                        "score": 480
                    }
                ]
            },
            {
                "name": "Must-Read Audio Articles",
                "type": "square",
                "content_type": "audio_article",
                "order": 4,
                "content": [
                    {
                        "article_id": "article_001",
                        "name": "The Future of AI",
                        "author_name": "Tech World",
                        "description": "An in-depth look at the future impact of artificial intelligence.",
                        "avatar_url": "https://bookbrush.com/wp-content/uploads/BookBrushImage-2021-5-11-20-5227-1024x1024.jpg",
                        "duration": 1200,
                        "release_date": "2023-05-10T10:00:00Z",
                        "score": 300
                    },
                    {
                        "article_id": "article_002",
                        "name": "Climate Change Solutions",
                        "author_name": "Environmental Review",
                        "description": "Exploring innovative solutions to address climate change.",
                        "avatar_url": "https://bookbrush.com/wp-content/uploads/BookBrushImage-2021-5-11-20-5228-1024x1024.jpg",
                        "duration": 1500,
                        "release_date": "2023-06-01T10:00:00Z",
                        "score": 285
                    }
                ]
            }
        ],
        "pagination": {
            "next_page": "/home_sections?page=2",
            "total_pages": 10
        }
    }
    """
    
    static func getHomeSectionsData() throws -> HomeSectionsListDTO {
        guard let jsonData = realAPIResponse.data(using: .utf8) else {
            throw NSError(domain: "MockData", code: 1, userInfo: [NSLocalizedDescriptionKey: "Failed to convert mock data to Data"])
        }
        
        return try JSONDecoder().decode(HomeSectionsListDTO.self, from: jsonData)
    }
    
    static var realAPIResponseData: Data {
        return realAPIResponse.data(using: .utf8)!
    }
    
    // MARK: - Search Mock Data
    
    static let searchAPIResponse = """
    {
        "sections": [
            {
                "name": "Search Results",
                "type": "square",
                "content_type": "podcast",
                "order": "1",
                "content": [
                    {
                        "podcast_id": "1612459752",
                        "name": "Tech Talk Today",
                        "description": "Latest technology insights and discussions",
                        "avatar_url": "https://example.com/tech-podcast.jpg",
                        "episode_count": "150",
                        "duration": "3600",
                        "language": "en",
                        "priority": "1",
                        "popularityScore": "95",
                        "score": "4.5"
                    },
                    {
                        "podcast_id": "1612459753",
                        "name": "Science Weekly",
                        "description": "Weekly science discoveries and breakthroughs",
                        "avatar_url": "https://example.com/science-podcast.jpg",
                        "episode_count": "75",
                        "duration": "2400",
                        "language": "en",
                        "priority": "2",
                        "popularityScore": "85",
                        "score": "4.2"
                    },
                    {
                        "podcast_id": "1612459754",
                        "name": "Business Insights",
                        "description": "Deep dive into business strategies and market trends",
                        "avatar_url": "https://example.com/business-podcast.jpg",
                        "episode_count": "200",
                        "duration": "4200",
                        "language": "en",
                        "priority": "3",
                        "popularityScore": "90",
                        "score": "4.3"
                    }
                ]
            },
            {
                "name": "Related Episodes",
                "type": "2_lines_grid",
                "content_type": "episode",
                "order": "2",
                "content": [
                    {
                        "podcast_id": "1612459755",
                        "name": "AI Revolution",
                        "description": "Understanding AI trends and their impact",
                        "avatar_url": "https://example.com/ai-episode.jpg",
                        "episode_count": "50",
                        "duration": "1200",
                        "language": "en",
                        "priority": "4",
                        "popularityScore": "80",
                        "score": "3.8"
                    },
                    {
                        "podcast_id": "1612459756",
                        "name": "Future of Work",
                        "description": "How technology is reshaping the workplace",
                        "avatar_url": "https://example.com/work-episode.jpg",
                        "episode_count": "30",
                        "duration": "1800",
                        "language": "en",
                        "priority": "5",
                        "popularityScore": "75",
                        "score": "3.6"
                    }
                ]
            }
        ]
    }
    """
    
    static func getSearchData() throws -> SearchResultDTO {
        guard let jsonData = searchAPIResponse.data(using: .utf8) else {
            throw NSError(domain: "MockData", code: 2, userInfo: [NSLocalizedDescriptionKey: "Failed to convert search mock data to Data"])
        }
        
        return try JSONDecoder().decode(SearchResultDTO.self, from: jsonData)
    }
    
    static var searchAPIResponseData: Data {
        return searchAPIResponse.data(using: .utf8)!
    }
}