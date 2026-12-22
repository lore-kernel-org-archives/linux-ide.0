Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926237;
	b=wSh/YyapPH4dAR5qPKQAEMxm7W4A83FG6pFFYOyOyC4qlSOfYsYjnkaOabcrtkjaK2tG
	 gEvfdM+B7DypYfslGq/zh6fd08mhs71wKNTM+ldXLdTsCiLQGGJa9ar4bGLfEVQQbweIb
	 KCWIZCPQLMEmmLwmU9yvYmkYCwK3PVeASH4Vh+RhbyfjmjF9Or+x2D+3U4v5FzJRk6gc4
	 H7OX6vKKs+wSZQ1KbOlU1UBJhF96+2W41tfFioHQiVFnuZz7FWhbzvyVOXFGa+52YntbN
	 +1GrLymeH0Gfm4MOHI4yE0F0LyI504TGgwm7Tj17pD3kL/lvCfAKFLdjwNyTrNdf6EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926237;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=55WQiqtCi3feAz0vTLDhjm2zyYCKluZHyv8IOLWRlcY=;
	b=y64ZWjSgYk7v0d5KKwbU6iXRcpMv5sn6dhUyuwLsjb12IqlKOWnhvU8yuhGZ9Cc8+wf/
	 SY5iXvXm8eeoRCsM2jqJvdPvUe7M75CKEf1bvt0KmFJLXUpcbkNKZ351/daJj7AbULXH5
	 cLyHTTEgNXC+ydwuIyZo6iFcMLrCoZ2sUxYbdLJevIPUlo4TlOCX53I0/bx1Shv21UcI5
	 AenxA0MvZ7siCOTvTX8CdMDgfE/KW4h0Uuo18Kq1p3fDzA860fw51xeWkolt5wKZ7/sk+
	 9Q3EI/wZCOE0qA5aNFbup+tZQyv1YCg7w8PE6XfQRnt+8Ik4lTntKXIShdWDnqHfHww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWZL1CSo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8DB606A31A;
	Tue, 22 Dec 2026 07:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWZL1CSo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18341F000DC;
	Tue, 22 Dec 2026 07:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926237;
	bh=55WQiqtCi3feAz0vTLDhjm2zyYCKluZHyv8IOLWRlcY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LWZL1CSooF53yeotbGo0TKg4ts06xFZYvoWhj74gA8GEwXaoBVWsJb4r1yYMaBPtB
	 QV2fq0fcvsU85aZcIrl4ewZDOPlRLXPhV9B3bzH7PSIO8myakisZgcpTqFPUz6uwuT
	 enOPVKrgkPFJ5FS0YEm2MbHvp9XxjScXvc2hX3Z3883yyMN0kbm+5uqj7P9P1SLX30
	 Nh2u1Bgr6XYn5AH15tDXmwNeqXbvgwQBg5cms52sx0FxVsiwwGsc2We72lmOiXkFwv
	 tWh6TcnsTQzsnp5fhKRNGrHQZfheDWFvoVShxzgDb+GXGibWz/BBL0ktw4pKo9vXrx
	 j+rV/rpKfzcZw==
Message-ID: <5466e918-70d5-4247-b95c-3272e3823dc3@kernel.org>
Date: Tue, 22 Dec 2026 16:57:14 +0900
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
Subject: Re: [PATCH v2] ata: ahci_st: Resume host if asserting power-down
 fails during suspend
To: Lee Jones <lee@kernel.org>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Niklas Cassel <cassel@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Francesco Virlinzi <francesco.virlinzi@st.com>,
 Alexandre Torgue <alexandre.torgue@st.com>, Tejun Heo <tj@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-ide@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216155845.2474435-1-lee@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261216155845.2474435-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 00:58, Lee Jones wrote:
> In st_ahci_suspend(), if st_ahci_assert_pwrdwn() fails after
> ahci_platform_suspend_host() succeeds, the error is returned without
> deasserting the power-down reset control or resuming the host.  Because
> syscfg_reset_program_hw() writes the power-down bit before polling the
> acknowledge bit and does not clear it on timeout, resuming the host
> without deasserting drv_data->pwr would leave the controller powered
> down and unusable.
> 
> Deassert drv_data->pwr before returning when st_ahci_assert_pwrdwn()
> fails.  If deassertion succeeds, reconfigure the OOB register (as
> st_ahci_resume() does) and call ahci_platform_resume_host(); if
> deassertion fails, log the error and return without accessing MMIO on
> a powered-down controller.
> 
> Fixes: 761a8c2765df ("ahci: st: Invoke AHCI Platform Suspend/Resume")
> Closes: https://sashiko.dev/#/bug/linux-56256f75-315b-4a3b-a3e8-41382524c28d
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied to for-7.5-fixes. Thanks!

-- 
Damien Le Moal
Western Digital Research
