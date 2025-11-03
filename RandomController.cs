using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet(Name = "GetRandom")]
        public IEnumerable<string> Get()
        {
            return Summaries;
        }

        [HttpGet("{id}", Name = "GetRandomById")]
        public IActionResult Get(int id)
        {
            if (id >= 0 && id < Summaries.Length)
            {
                return Ok(Summaries[id]);
            }
            
            return NotFound();
        }

        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }
            
            // In a real application, you would add the value to a data store
            _logger.LogInformation($"New random value added: {value}");
            
            return CreatedAtAction(nameof(Get), new { id = Summaries.Length }, value);
        }
    }
}