"""Scale-Agnostic AI Multi-Document Summarizer"""

import from byllm {Model};

# --- GLOBAL LLM CONFIGURATION ---
global llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

"""Summarize a given text."""
func generate_summary(text) by llm;

"""Extract key points or keywords."""
func extract_keywords(text) by llm;

# --- WALKERS AND NODES ---

walker MultiTextSummarizer {
    has texts;
    can start;
    can process_docs;
}

node turn {
    has text;
    has summary;
    has keywords;
}

# --- MAIN ENTRY POINT ---
entrypoint {
    docs = [
        "Jac makes it easy to build adaptive AI systems with graph-based logic.",
        "Scale-agnostic design allows developers to run the same code from small to massive environments.",
        "LLMs are revolutionizing automation, creativity, and intelligent software systems."
    ];
    spawn MultiTextSummarizer with texts=docs;
}

# --- IMPLEMENTATION SECTION ---

impl MultiTextSummarizer.start {
    # Create one turn node for each document text
    for txt in self.texts {
        existing_turns = [root --> turn];
        found = false;

        for node in existing_turns {
            if node.text == txt {
                found = true;
                break;
            }
        }

        if not found {
            root ++> turn with text=txt;
        }
    }

    # Start processing each node
    visit [root --> turn];
}

impl MultiTextSummarizer.process_docs {
    if [-->] {
        # If there are more nodes to process, continue traversal
        visit [-->];
    } else {
        # Perform AI analysis on this node
        here.summary = generate_summary(here.text);
        here.keywords = extract_keywords(here.text);

        log "==================================================";
        log "Original Text:";
        log here.text;
        log "\nSummary:";
        log here.summary;
        log "\nKeywords:";
        for word in here.keywords {
            log f"- {word}";
        }
        log "==================================================\n";

        disengage;
    }
}
