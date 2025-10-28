using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class Controller_6775d52a8abe5eab : ControllerBase
    {
        private readonly ILogger<Controller_6775d52a8abe5eab> _logger;

        public Controller_6775d52a8abe5eab(ILogger<Controller_6775d52a8abe5eab> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var data = new
            {
                message = "Hello from the randomly named controller!",
                timestamp = DateTime.UtcNow,
                id = Guid.NewGuid().ToString()
            };
            
            return Ok(data);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(string id)
        {
            if (string.IsNullOrEmpty(id))
            {
                return BadRequest("ID cannot be null or empty");
            }

            var item = new
            {
                id = id,
                name = $"Item {id}",
                description = "This is a randomly generated item",
                createdAt = DateTime.UtcNow
            };

            return Ok(item);
        }

        [HttpPost]
        public IActionResult Create([FromBody] CreateItemRequest request)
        {
            if (request == null)
            {
                return BadRequest("Request body cannot be null");
            }

            var newItem = new
            {
                id = Guid.NewGuid().ToString(),
                name = request.Name ?? "Default Name",
                value = request.Value,
                status = "Created",
                createdAt = DateTime.UtcNow
            };

            return CreatedAtAction(nameof(GetById), new { id = newItem.id }, newItem);
        }
    }

    public class CreateItemRequest
    {
        public string? Name { get; set; }
        public int Value { get; set; }
    }
}