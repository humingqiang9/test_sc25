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
                Timestamp = DateTime.UtcNow
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomValue = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Value = new Random().NextDouble() * 100
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation("POST request received with data: {@Data}", data);
            
            var response = new
            {
                Success = true,
                Message = "Data received successfully",
                ServerTime = DateTime.UtcNow
            };
            return Ok(response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            _logger.LogInformation("PUT request for ID {Id} with data: {@Data}", id, data);
            
            var response = new
            {
                Success = true,
                Message = $"Item {id} updated successfully",
                Id = id
            };
            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation("DELETE request for ID {Id}", id);
            
            var response = new
            {
                Success = true,
                Message = $"Item {id} deleted successfully"
            };
            return Ok(response);
        }
    }
}