package main

import (
	"log"
	"master-api/models"
	"master-api/routes"

	"github.com/gin-contrib/cors"
	"github.com/gin-gonic/gin"
	"gorm.io/driver/sqlite"
	"gorm.io/gorm"
)

var db *gorm.DB

func main() {
	// データベース接続
	var err error
	db, err = gorm.Open(sqlite.Open("master.db"), &gorm.Config{})
	if err != nil {
		log.Fatal("データベース接続失敗:", err)
	}

	// マイグレーション
	db.AutoMigrate(&models.Master{})

	// Ginルーター設定
	r := gin.Default()

	// CORS設定
	config := cors.DefaultConfig()
	config.AllowOrigins = []string{"http://localhost:3000"}
	config.AllowMethods = []string{"GET", "POST", "PUT", "DELETE", "OPTIONS"}
	config.AllowHeaders = []string{"Origin", "Content-Type", "Accept"}
	r.Use(cors.New(config))

	// ルート設定
	routes.SetupRoutes(r, db)

	// サーバー起動
	log.Println("サーバーを起動します: http://localhost:8080")
	r.Run(":8080")
}
