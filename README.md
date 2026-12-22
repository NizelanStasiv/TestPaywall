# TestPaywall
1 - The test project uses the MVVM pattern, with small view components—simply because that is the architecture I am most accustomed to working with.

2 - Although the test assignment specified a "single-screen" app, it also mentioned "opening the Privacy Policy, Terms, etc.," so I decided to add a separate screen for the Privacy Policy and Terms.
- I also added popups to notify the user about purchases and restorations, as well as the deletion of "local test data."
- I included a state representing an active purchase, with the option to remove it on the fly to allow for a retry.

3 - I used AI to assist with writing the code, while I handled the creation of the repository and core project files, defined the key features, and conducted testing.
- Following testing, I made several adjustments to improve the screen's appearance:
- The Privacy Policy and Terms buttons were displaying awkward line breaks when there wasn't enough screen width.
- On the Privacy Policy screen, the text did not disappear properly during scrolling and would overlap with the status bar.
- Additionally, after testing, I determined it would be beneficial to include a state representing a completed purchase.
