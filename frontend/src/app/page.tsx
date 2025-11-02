'use client';

import { useEffect, useState } from 'react';
import { MastersApi, Configuration, Master } from '@/lib/api-client';
import MasterList from '@/components/MasterList';
import MasterForm from '@/components/MasterForm';

export default function Home() {
  const [masters, setMasters] = useState<Master[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [editingMaster, setEditingMaster] = useState<Master | null>(null);
  const [showForm, setShowForm] = useState(false);

  const api = new MastersApi(
    new Configuration({
      basePath: 'http://localhost:8080/api/v1',
    })
  );

  const fetchMasters = async () => {
    try {
      setLoading(true);
      setError(null);
      const data = await api.getMasters();
      setMasters(data);
    } catch (err) {
      setError('データの取得に失敗しました');
      console.error(err);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchMasters();
  }, []);

  const handleCreate = () => {
    setEditingMaster(null);
    setShowForm(true);
  };

  const handleEdit = (master: Master) => {
    setEditingMaster(master);
    setShowForm(true);
  };

  const handleDelete = async (id: number) => {
    if (!confirm('本当に削除しますか?')) return;

    try {
      await api.deleteMaster({ id });
      await fetchMasters();
    } catch (err) {
      alert('削除に失敗しました');
      console.error(err);
    }
  };

  const handleFormClose = () => {
    setShowForm(false);
    setEditingMaster(null);
  };

  const handleFormSuccess = async () => {
    setShowForm(false);
    setEditingMaster(null);
    await fetchMasters();
  };

  return (
    <div className="min-h-screen bg-gray-50">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div className="mb-8">
          <h1 className="text-3xl font-bold text-gray-900">マスタ管理システム</h1>
          <p className="mt-2 text-sm text-gray-600">
            マスタデータの作成・編集・削除が行えます
          </p>
        </div>

        <div className="mb-4">
          <button
            onClick={handleCreate}
            className="bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 px-4 rounded-lg shadow-md transition duration-200"
          >
            + 新規作成
          </button>
        </div>

        {error && (
          <div className="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded mb-4">
            {error}
          </div>
        )}

        {loading ? (
          <div className="flex justify-center items-center h-64">
            <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
          </div>
        ) : (
          <MasterList
            masters={masters}
            onEdit={handleEdit}
            onDelete={handleDelete}
          />
        )}

        {showForm && (
          <MasterForm
            master={editingMaster}
            onClose={handleFormClose}
            onSuccess={handleFormSuccess}
          />
        )}
      </div>
    </div>
  );
}
