#include "PlayerInputHandler.h"
#include "Components/InputComponent.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerController.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Initialize movement values
	MoveForwardValue = 0.0f;
	MoveRightValue = 0.0f;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();

	// Setup input bindings if possible
	SetupInputBindings();
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

	// Handle movement if this actor is a character
	if (ACharacter* Character = Cast<ACharacter>(GetWorld()->GetFirstPlayerController()->GetCharacter()))
	{
		// Add movement input
		if (MoveForwardValue != 0.0f)
		{
			Character->AddMovementInput(Character->GetActorForwardVector(), MoveForwardValue);
		}

		if (MoveRightValue != 0.0f)
		{
			Character->AddMovementInput(Character->GetActorRightVector(), MoveRightValue);
		}
	}
}

void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		MoveForwardValue = Value;
	}
	else
	{
		MoveForwardValue = 0.0f;
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		MoveRightValue = Value;
	}
	else
	{
		MoveRightValue = 0.0f;
	}
}

void APlayerInputHandler::Jump()
{
	ACharacter* Character = Cast<ACharacter>(GetWorld()->GetFirstPlayerController()->GetCharacter());
	if (Character)
	{
		Character->Jump();
	}
}

void APlayerInputHandler::SetupInputBindings()
{
	// This function would typically be called in the character class or player controller
	// For a complete implementation, you would bind these functions to input events
	if (APlayerController* PlayerController = Cast<APlayerController>(GetWorld()->GetFirstPlayerController()))
	{
		if (UInputComponent* InputComponent = PlayerController->InputComponent)
		{
			// Example bindings (uncomment and adjust as needed for actual use)
			/*
			InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
			InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
			InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
			*/
		}
	}
}