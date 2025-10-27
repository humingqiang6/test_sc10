using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var random = new Random();
            var randomNumber = random.Next(1, 100);
            return Ok(new { message = "Random number generated", value = randomNumber });
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }
            
            return Ok(new { id = id, message = $"Details for item {id}" });
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            if (data == null)
            {
                return BadRequest("Data cannot be null");
            }
            
            return CreatedAtAction(nameof(GetById), new { id = 1 }, new { id = 1, data = data, message = "Item created" });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }
            
            if (data == null)
            {
                return BadRequest("Data cannot be null");
            }
            
            return Ok(new { id = id, data = data, message = "Item updated" });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }
            
            return Ok(new { id = id, message = "Item deleted" });
        }
    }
}