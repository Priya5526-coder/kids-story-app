const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();

exports.newStoryNotification = functions.firestore
  .document("stories/{storyId}")
  .onCreate(async (snap, context) => {

    const story = snap.data();

    const payload = {
      notification: {
        title: "New Story Added 📚",
        body: story.title || "A new story is available!",
      }
    };

    return admin.messaging().sendToTopic("stories", payload);
  });
