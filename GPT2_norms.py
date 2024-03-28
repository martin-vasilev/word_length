import csv
import torch
from transformers import GPT2Tokenizer, GPT2LMHeadModel

# Load pre-trained model and tokenizer
tokenizer = GPT2Tokenizer.from_pretrained("gpt2")
model = GPT2LMHeadModel.from_pretrained("gpt2")

# Set the model to evaluation mode
model.eval()

# Define function to generate predictions
def generate_predictions(sentences, num_predictions=20):
    predictions = []
    for sentence in sentences:
        inputs = tokenizer.encode(sentence, return_tensors="pt", max_length=50, truncation=True)

        # Generate predictions
        with torch.no_grad():
            outputs = model.generate(inputs, max_length=inputs.shape[-1] + 20, num_return_sequences=num_predictions, temperature=0.7, pad_token_id=tokenizer.eos_token_id)

        # Decode the generated output sequences
        decoded_predictions = [tokenizer.decode(output, skip_special_tokens=True) for output in outputs]

        predictions.append(decoded_predictions)

    return predictions

# Define your sentences
sentences = [
    "The company banquet yesterday offered a selection of",
    "After failing to complete their homework, the students'",
    "Police are appealing for information following a bank robbery by a",
    # Add the remaining sentences here...
]

# Generate predictions
predictions = generate_predictions(sentences)

# Save predictions to CSV
with open("predictions_gpt2.csv", "w", newline="") as csvfile:
    writer = csv.writer(csvfile)
    writer.writerow(["id", "sent", "predicted_words"])
    for idx, (sentence, preds) in enumerate(zip(sentences, predictions), start=1):
        for pred in preds:
            writer.writerow([idx, sentence, pred])
