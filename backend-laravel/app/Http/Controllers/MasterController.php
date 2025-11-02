<?php

namespace App\Http\Controllers;

use App\Models\Master;
use App\Http\Requests\StoreMasterRequest;
use App\Http\Requests\UpdateMasterRequest;
use App\Http\Resources\MasterResource;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;

class MasterController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(): AnonymousResourceCollection
    {
        $masters = Master::orderBy('id', 'desc')->get();
        return MasterResource::collection($masters);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(StoreMasterRequest $request): MasterResource
    {
        $master = Master::create($request->validated());
        return new MasterResource($master);
    }

    /**
     * Display the specified resource.
     */
    public function show(Master $master): MasterResource
    {
        return new MasterResource($master);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(UpdateMasterRequest $request, Master $master): MasterResource
    {
        $master->update($request->validated());
        return new MasterResource($master);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Master $master): JsonResponse
    {
        $master->delete();
        return response()->json(['message' => '削除しました']);
    }
}
