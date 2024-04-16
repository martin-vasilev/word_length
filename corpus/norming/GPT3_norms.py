import openai
import csv

import pandas as pd

# Set up OpenAI API key
openai.api_key = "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"

# Define function to generate predictions
def generate_predictions(sentences, num_predictions=10):
    all_predictions = []
    for sentence in sentences:
        predictions = []
        for _ in range(num_predictions):
            # Prompt format: "Given the partial sentence: 'The company banquet yesterday offered a selection of', the next word is:"
            prompt = f"Given the partial sentence: '{sentence.strip()}', the next word is:"
            
            # Generate completion from GPT-3
            completion = openai.completions.create(
                model="gpt-3.5-turbo-instruct",  # Choose the model according to your preference
                prompt=prompt,
                max_tokens=20,
                n=1,
                stop=None,
                temperature=0.7
            )
            
            # Extract predicted word from completion
            predicted_word = completion.choices[0].text.strip()
            predictions.append(predicted_word)
        
        all_predictions.append(predictions)
    
    return all_predictions

# Define your sentences

df = pd.read_excel('Study_corpus.xlsx', sheet_name='w1long')
sentences= df['sent'].tolist()
#sentences = [
#    "The company banquet yesterday offered a selection of"
#    # Add the remaining sentences here...
#]

# Generate predictions
predictions = generate_predictions(sentences)

# Save predictions to CSV
with open("predictions_w1long.csv", "w", newline="") as csvfile:
    writer = csv.writer(csvfile)
    writer.writerow(["id", "sent", "predicted_words"])
    for idx, (sentence, preds) in enumerate(zip(sentences, predictions), start=1):
        for pred in preds:
            writer.writerow([idx, sentence, pred])
