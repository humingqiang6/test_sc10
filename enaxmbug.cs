using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomlyNamedController : ControllerBase
    {
        private readonly ILogger<RandomlyNamedController> _logger;

        public RandomlyNamedController(ILogger<RandomlyNamedController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new
            {
                Id = new Random().Next(1, 100),
                Name = "Random Item",
                CreatedAt = DateTime.UtcNow
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var randomValue = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Value = new Random().NextDouble()
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Create([FromBody] CreateRandomModel model)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            var result = new
            {
                Id = new Random().Next(1, 1000),
                Name = model.Name,
                CreatedAt = DateTime.UtcNow
            };
            return CreatedAtAction(nameof(GetById), new { id = result.Id }, result);
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] UpdateRandomModel model)
        {
            if (id <= 0 || !ModelState.IsValid)
            {
                return BadRequest();
            }

            var result = new
            {
                Id = id,
                Name = model.Name,
                UpdatedAt = DateTime.UtcNow
            };
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            // In a real application, you would delete the item from a database
            return NoContent();
        }
    }

    public class CreateRandomModel
    {
        public string? Name { get; set; }
        public string? Description { get; set; }
    }

    public class UpdateRandomModel
    {
        public string? Name { get; set; }
        public string? Description { get; set; }
    }
}