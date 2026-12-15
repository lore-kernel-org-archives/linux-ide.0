Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312424;
	b=i/oQzOWXB1Ex1Gcb+sVWr9vMnqMRJwYlf3Yt15zUg1QLXlS8aWzgNfyB8ZALk5r8a2Tz
	 u4jhQZmWpEDr6xVeBPAqWtKKEQcymtsdNRYEGXgxijrMsjp73moSkNmgEK/jd26nDa5It
	 YhhAz0JGvuZnWx8t9EmO+qsm9RsvzloFx3+hUIau5f9gH69qZlBFvAjaTTvBnTU0+jU3Q
	 hCpoh9W7iBe5fXHjLJ4yQGWUBzjRlCdGmURNQnqB8ZyEvrTD1mCWxALAkGeiklR3PQri0
	 ZFodByBle5muFjuVI2k5gei/bd1fMNwVWQOcWw7+2LtgOYWTNbHouUzy7eQT62JCRUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312424;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yEpiayMVwZdaDjVwKgQCzfpj+DkHPKBKvb9mmaSdV28=;
	b=UB9sW5Lyz2oRtfTlNeFlGZ7l2iv+x9y7bjUmnXU16TlAheKPGtCYZkcoKM4umtLzsVSW
	 wkkBFiNLSwiIFrYLapW2boxA1q5KEnkLhZ6MNQkw04sjEm6kPq1S20BkgzRKJ9bTlErvl
	 GPp5787Kv0XOBoGPvkaWGMCiSQ+BtSoER7ZPdzvEagxBMheR8LsPFg5aKhwupI5VSKc2g
	 I109sfBEtprBvrFDlrU6knE4zkUQtNjis59elLUHQ82Yc+UBWElk8XA6itowLoI4M8cht
	 vRYwC3PaAsbh6x02h4mo2Aa5T+FjhsR4qdUcx9OnPZ/ofJ6XvbFlb1VBHTLbwkzYgmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0eddqEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92287606A31D;
	Tue, 15 Dec 2026 05:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0eddqEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A2B51F00936;
	Tue, 15 Dec 2026 05:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312424;
	bh=yEpiayMVwZdaDjVwKgQCzfpj+DkHPKBKvb9mmaSdV28=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=S0eddqEwvy0B01qGeVM6/wdFaaKru60cpAkdJUnamWmemF5ETIegNHtrxC62LxVYm
	 DR00C90I84ROTZ64tmyZlnakaDDjQ3PDipEZ1dm2q7NspsunffY52kSU9MA2GcvsKj
	 J3OArTK+khIlKRr7WrqoA0l/9dUeDMKVGUjITawhqfEqQrRI9G8m1if4UUIoEi60NI
	 DUuDo11t2c9EG84s9OgW0Fzs8qrpIz0PYXVeY9pqoBr3/B6R3hCblMM7yr+wMj5C+w
	 LAz0go0bEBM4sbHwo1v8MyczVH7WPHMh54VNJnvrnmJljKPBj7OenXDVc+pP7d/MWG
	 vj2ucD0kulHcg==
Message-ID: <c81c7d8b-a334-4c67-ba64-86cc48e249a4@kernel.org>
Date: Tue, 15 Dec 2026 14:27:01 +0900
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ata: libata-transport: avoid 32-bit overflow in
 ata_show_ering()
To: Jingyi Sun <1045704958@qq.com>, Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <tencent_A897533577555DD70A2D2126783CB4D91607@qq.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <tencent_A897533577555DD70A2D2126783CB4D91607@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 22:13, Jingyi Sun wrote:
> In ata_show_ering(), rem is a u32 remainder in [0, HZ - 1] and
> NSEC_PER_SEC is 1000000000L. On 32-bit architectures where long is
> 32 bits, rem * NSEC_PER_SEC overflows 32-bit arithmetic for every
> rem >= 5 (95% of timestamps at HZ=100, 98% at HZ=250, and 99.5% at
> HZ=1000) before dividing by HZ.
> 
> For example, at HZ=100 with rem=50 (0.500000000 s), the wrapped value
> prints 027553597 instead of 500000000.
> 
> Widen rem to u64, use div_u64(), and update the format specifier to
> "[%5llu.%09llu]" so the sub-second nanosecond field is computed and
> printed accurately on 32-bit architectures.
> 
> Fixes: f3f99d37e668 ("ata: fix "ering" sysfs time printing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Applied to for-7.5. Thanks!

-- 
Damien Le Moal
Western Digital Research
