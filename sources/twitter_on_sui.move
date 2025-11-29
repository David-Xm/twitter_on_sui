/*
/// Module: twitter_on_sui
module twitter_on_sui::twitter_on_sui;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions

module twitter_on_sui::twitter_on_sui;

use std::ascii::String;

public struct UserProfile has key {
    id: UID,
    username: String,
    bio: String,
    points: u64,
    followers: u64,
    following: u64,
    posts: vector<object::ID>
}

public struct Post has key, store{
    id: UID,
    likes: u64,
    retweets: u64,
    reposts: u64,
    points_gen: u64,
    post: String,
}


public fun new_user(username:String, bio:String, ctx: &mut TxContext){

    let user = UserProfile {
        id: object::new(ctx),
        username,
        bio,
        points: 0,
        followers: 0,
        following:0,
        posts: vector::empty()
    };

    transfer::transfer(user, ctx.sender());

}


public fun create_post(user: &mut UserProfile, post: String,
 ctx: &mut TxContext){
 }
