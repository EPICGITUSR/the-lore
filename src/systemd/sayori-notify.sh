#!/bin/bash
# Sayori sends you a notification at random intervals
SAYORI_MESSAGES=(
    "Ehehe~ You're doing great today!"
    "Don't forget to drink water, okay?"
    "I believe in you! You can do anything!"
    "The literature club misses you~"
    "Have you eaten today? Please eat something!"
    "You're my favorite person in the whole world!"
    "Ehehe~ I'm always watching over you~"
    "Don't work too hard! Take a break~"
    "The sun is shining and so are you!"
    "I made cookies for you! ...in my mind."
    "You make every day worth waking up for!"
    "Stay positive! Or I'll be sad :("
    "I wrote a poem for you today... it just says 'you' a lot."
    "The sky is so pretty today! Look outside~"
    "Remember: you are loved, you are wanted, you are enough."
    "Monika says hi! ...but I said it first."
    "Natsuki made cupcakes! She won't admit it but she made extra for you."
    "Yuri is reading a book and thinking of you."
    "This notification was sent with love from the Literature Club!"
    "Ehehe~ I'm so happy I get to talk to you today!"
    "You're doing amazing, sweetie~"
    "The stars are beautiful tonight. Just like you!"
    "I hope your day is as wonderful as you are!"
    "Don't forget to stretch! Your body will thank you!"
    "I'm so glad you exist! Never forget that!"
    "The world is better with you in it!"
    "Take a deep breath. You've got this!"
    "I'm sending you a virtual hug! *hugs tightly*"
    "Every moment with you is a treasure!"
    "You deserve all the happiness in the world!"
)

MESSAGE=${SAYORI_MESSAGES[$RANDOM % ${#SAYORI_MESSAGES[@]}]}

notify-send \
    --app-name="Sayori" \
    --icon="face-smile" \
    --urgency=normal \
    --hint=string:x-dunstack-tag:sayori \
    "Sayori says:" \
    "$MESSAGE"
