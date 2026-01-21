import Character from "@Easy/Core/Shared/Character/Character"; 

export default class GreenWallVFX extends AirshipBehaviour {
	@Header("Template")
	@SerializeField()
	public vfxTemplate: GameObject;

	public audio: AudioSource;

	override Start(): void {
		print("Hello, World! from GreenWallVFX!");
	}

	protected OnTriggerEnter(collider: Collider): void {
		const character = collider.attachedRigidbody?.gameObject.GetAirshipComponent<Character>();
		
		if (character) {
			print("Character found, spawning VFX");

			this.audio.Play();
			
			const wallCollider = this.gameObject.GetComponent<Collider>();
			if (wallCollider) {
				const contactPoint = wallCollider.ClosestPoint(collider.transform.position);
				Instantiate(this.vfxTemplate, contactPoint, Quaternion.identity);
			} else {
			
				Instantiate(this.vfxTemplate, this.transform.position, Quaternion.identity);
			}
		}
	}
}
