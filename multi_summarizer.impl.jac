# --- IMPLEMENTATION FILE ---

impl MultiTextSummarizer.start {
    # Spawn one node per text document
    for txt in self.texts {
        # Check if this text already has a node connected
        let existing_turns = [root --> (`?turn)];
        if not existing_turns {
            new_node = root ++> turn(txt);
        }
    }
    # Begin processing each node in turn
    visit [root --> (`?turn)];
}

impl MultiTextSummarizer.process_docs {
    if [-->] {
        visit [-->];
    } else {
        # Perform AI operations for this node
        here.summary = generate_summary(here.text);
        here.keywords = extract_keywords(here.text);

        print("==================================================");
        print("Original Text:");
        print(here.text);
        print("\nSummary:");
        print(here.summary);
        print("\nKeywords:");
        for word in here.keywords {
            print(f"- {word}");
        }
        print("==================================================\n");

        disengage;
    }
}
