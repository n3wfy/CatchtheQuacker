import Character from "@Easy/Core/Shared/Character/Character"; 
import { Airship } from "@Easy/Core/Shared/Airship";
export default class AnimPlayer extends AirshipBehaviour {
	@Header("Insert Sources")
	@SerializeField()
	public animation: Animation;
	public audio: AudioSource;
	public character: Character;

	override Start(): void {
		print("Quack, World! From AnimPlayer");
	}

	protected OnTriggerEnter(collision: Collider): void {
		// variable called character which does stuff
		const character = Airship.Characters.FindByCollider(collision);

		if (character) {
			//if the above happens (character variable), then play attatched animation & audio
			print("Hello!!!!");
			this.animation.Play();
			this.audio.Play();
		}
	}
}