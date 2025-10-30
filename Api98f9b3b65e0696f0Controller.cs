using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class Api98f9b3b65e0696f0Controller : ControllerBase
    {
        private readonly ILogger<Api98f9b3b65e0696f0Controller> _logger;

        public Api98f9b3b65e0696f0Controller(ILogger<Api98f9b3b65e0696f0Controller> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = $"Random Item {new Random().Next(1, 100)}",
                Timestamp = DateTime.UtcNow
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}",
                Value = new Random().NextDouble(),
                Timestamp = DateTime.UtcNow
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            if (data == null)
                return BadRequest("Data cannot be null");

            _logger.LogInformation("Received POST request with data");

            var response = new { 
                Message = "Data received successfully",
                ProcessedAt = DateTime.UtcNow,
                Id = new Random().Next(1, 1000)
            };
            return Ok(response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            _logger.LogInformation($"Received PUT request for ID: {id}");

            var response = new { 
                Message = $"Item {id} updated successfully",
                Id = id,
                UpdatedAt = DateTime.UtcNow
            };
            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            _logger.LogInformation($"Received DELETE request for ID: {id}");

            var response = new { 
                Message = $"Item {id} deleted successfully",
                DeletedAt = DateTime.UtcNow
            };
            return Ok(response);
        }
    }
}