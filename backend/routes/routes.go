package routes

import (
	"master-api/handlers"

	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

func SetupRoutes(r *gin.Engine, db *gorm.DB) {
	handler := &handlers.MasterHandler{DB: db}

	api := r.Group("/api/v1")
	{
		masters := api.Group("/masters")
		{
			masters.GET("", handler.GetMasters)
			masters.GET("/:id", handler.GetMaster)
			masters.POST("", handler.CreateMaster)
			masters.PUT("/:id", handler.UpdateMaster)
			masters.DELETE("/:id", handler.DeleteMaster)
		}
	}

	// ヘルスチェック
	r.GET("/health", func(c *gin.Context) {
		c.JSON(200, gin.H{"status": "ok"})
	})
}
