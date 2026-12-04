### Santos Karel ALwina M.
### 2024-1004162
### INF241

### Laboratory 0: Dicussion 
### Setting up Flutter for the first time had a few bumps, like getting the system PATH variables right, fixing missing Android SDK licenses using flutter doctor, and getting the emulator to actually start. I had to look closely at the error messages in the terminal, run flutter doctor android-licenses to accept the missing agreements, and check online guides to make sure all the native Android tools were installed properly. Working through these issues helped me understand how Flutter connects with native tools like Gradle and the Android SDK. To make things easier in the future, I plan to write down my setup steps and keep all my development tools properly updated from the start. 

### Lab Activity 1: Discussion
### To make sure images only appear when a post actually has one, I replaced the default empty placeholder box with a smart condition that checks each post individually. Whenever a post includes a photo, the app automatically loads and displays the image in the feed. On the other hand, if a post is meant to be text-only and has no picture attached, the app completely hides the image area instead of showing a blank box. This makes the newsfeed look much cleaner and keeps the spacing natural between different types of posts.

### Lab Activity 2: Discussion
### To handle the 10 posts and 20 notifications without repeating the same layout code over and over, I stored all the details in lists and let the app generate each card automatically as you scroll. Instead of manually building every single post, the app reads from the list to display each person's name, post text, likes, date, and unique photo. I also updated the app so the top title changes whenever you switch tabs, added a third Profile tab at the bottom, renamed the app to RelConnect, and applied a custom teal color theme. One of the main challenges I ran into was keeping the layout neat, making sure each post showed a different picture, and avoiding text or screen cutoffs with longer lists. I fixed this by letting each post card accept its own individual image link and placing both the newsfeed and notifications inside smooth scrolling containers with clean dividers and proper spacing. 

