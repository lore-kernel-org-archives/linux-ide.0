Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484282;
	b=UuiT3HKU5OcILLXk3LX9VZ8Ac86IOrHqIR+BFY6g2azcKq4Ot4fmojr5zOzmwRCD3WjW
	 vvJRBIYeiQSLQFQ8BMbH4oYV2v9fd9ZGUcxETWT0XHK7O4SZAt78LXShfuQTdWS+N4KjG
	 3i3YmQW/rEarEUfLbao7MmPT1wCR64OHpKWftZDtXg3NkIGEYLdVFQ5TrcHoxyug14i3d
	 n7W6/efrx0Hy0bzSd9CEvhURM/LUKIhQ5OIOBzdchZXkCpnMAwD1onZeDS7OwXmwyEVI8
	 8auh7jqfoPNKhn5sfRz0xMym4w32Z+IhVi+A2+5d1v00rW4nXw+x0iOx2qr/emZ2Tnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484282;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+75sanUkqN8+xqMtQB6gocgKUFHfJGOnbqmwWu2Zjj0=;
	b=RfIQYxv3akabo/5QnOW1OwXTTm3/pgH0S6rUl3JSnnjSPeCrcLOy/2LbN9JnqFj3QJN8
	 ojU48JclQ6V4UQ510A3FsSoTXodjWUM538gSRQLy/srpdbtqDSeXBX4JDfy4a6maGqMWg
	 IQp1SL3XfBMvf+ufoFcc6Aq8SsKwfHzJHkEgJlFfLnzRhYjw1pdYK0A6TJn1GoT+7aYR5
	 WFFxxjSrrhaIyQzUQnNQK/Vt6J218UnDr1XplWGxyv9LJnmL4qHd6f/4ANwp6i9bVdXXs
	 8Ujc/kch9kW1D9B/q24Jalq0X7TwkXhUX8LGU2jjZ7J53QoFsRRrwkWHYWOk34D6yGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0NFS59L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199F6606A31D;
	Thu, 17 Dec 2026 05:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0NFS59L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBFEF1F00936;
	Thu, 17 Dec 2026 05:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484281;
	bh=+75sanUkqN8+xqMtQB6gocgKUFHfJGOnbqmwWu2Zjj0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=B0NFS59LZUEcx/FiyKxnGPbEDcNohOYO3j/2FrJhCC3tMoGn/Z4U5qBiasQZyOCC3
	 7fLmtAEPBPdKJ55FvrcTpYfPGDExNDEzIy3vepV0IZi7T5m/hkK54yWxJoABDOI7mO
	 fC91FAbdkk0oq0o4D+KxEvc1KvqyPAf6vMvFUHS8/pOd49eEUhFTwt2jhdjc0HFIf3
	 DHFxC8nT1yJCdkWIKsfxRuWefiUvrJZ+XjdO0EiiH2gGvAISRMgw23RjMOjhiAS9/0
	 jSNK4ysI1bVKtayXa8pTlo5RlJSt04R8QkQYhLOZKVdovDkDLdPvu/mJEXZZhg4fwO
	 FjSGu3omQzvbA==
Message-ID: <63d258bc-7b87-4a0e-9264-4bfc4c23b480@kernel.org>
Date: Thu, 17 Dec 2026 14:11:19 +0900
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
Subject: Re: [PATCH] ata: libata: fix lba_28_ok()/lba_48_ok() overflow
To: shao.mingyin@zte.com.cn, cassel@kernel.org, linux-ide@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261215163712432Zf9lWCSO37SDQsHq3KCde@zte.com.cn>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261215163712432Zf9lWCSO37SDQsHq3KCde@zte.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 17:37, shao.mingyin@zte.com.cn wrote:
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
> 
> lba_28_ok() and lba_48_ok() check the end of a transfer with an addition
> that can wrap.  A READ(16) or WRITE(16) command submitted through SG_IO
> can carry any 64-bit LBA, so an out-of-range block can pass the check and
> then be encoded into the ATA taskfile registers with the high bits
> dropped.  For example, the non-NCQ LBA28 path accepts block U64_MAX with
> a one-sector transfer and encodes LBA 0x0fffffff, which is valid data on
> a disk of at least 128 GiB.
> 
> Reject the starting block when it is already outside the addressable
> range, then check the end of the transfer as before.  This keeps the
> existing endpoint and sector-count limits and only rejects requests that
> would have wrapped.
> 
> Fixes: c6a33e2464ed ("[PATCH] libata CHS: LBA28/LBA48 optimization (revise #6)")
> Fixes: 97b697a11b07 ("[libata] LBA28/LBA48 off-by-one bug in ata.h")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

Applied to for-7.5. Thanks!

-- 
Damien Le Moal
Western Digital Research
