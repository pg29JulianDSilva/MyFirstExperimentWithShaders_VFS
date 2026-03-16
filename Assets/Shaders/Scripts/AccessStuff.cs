using UnityEngine;

public class AccessStuff : MonoBehaviour
{
    private Renderer _sinWave;
    void Start()
    {
        _sinWave = GetComponent<Renderer>();
    }

    // Update is called once per frame
    void Update()
    {
        //This one is using the float inside the render inside it. It is using the previews input system, so it wont work, but still is curous.
        _sinWave.material.SetFloat("Period", Input.mousePosition.x);
    }
}
