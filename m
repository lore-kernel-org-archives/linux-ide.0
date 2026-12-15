Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312548;
	b=ra/PD4KYHoD2Ly1pwS9vyALtNc+nzfAIpzDeZeQkfdEa5dAlS5qwMoBglxxZe7Kmbt4j
	 niD3F50brd3xFIIK57hw9yieUjhRSMrD2kiIe6VzNAMXqNfwYv1OWnf7UhO3ROvqWAwG2
	 Bm5Y65j4mVFmZthxpCO2V5DE0gBw42YqkJ/U9iUrt7/zNvFdue4Z/c9zcSeVfU9N5F9ot
	 S1QVyiI1TVpvM3r3vtWPgaMtDD4NuqZvc82FrZ35VHGgsILSF2cf6j7N06A+0qAMj8Ezo
	 nUXcy5c5CkX89FgDrm+ALHPVHVE5FSNtxdn5ZW8WgasNp2cOqMp7VgW9QM2f7oj8kAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312548;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pqGPX5n4CEmQYYuLiF8qg3Z3hgS6iyQBDMUSL6A7Xaw=;
	b=K33Up95xPgRDO1B1E+GFeHGSKgyHxeQbADIA1LszntDTucIkp+mqRQ+tLvCJ0NRiedG4
	 hVoojYZcElwg2bVmRQoDEIMeH9pq9/0ODdaRVVdMpxA0ZKhqwKRLnhAeM5vl7mHJHpA+k
	 X3GATEMIv4POkHYrueJqoKmsJrM2yRXWjHp++lScQaaL/16CaSTOxRQ/QvF+Z1q24LJPF
	 qF2lZnkurjgS/pVxr5S1q4vJDyVt1ZnMcb5/ohedkurwnNeZmggOW87FAqYpmjvt+2A/o
	 vJHqKIrCN889qczxQPSSkdhDP92uT6RIJUUKESlfvQt/1g6vaAz1U5hCMGe59D/TjiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRO5GDUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5651606A31D;
	Tue, 15 Dec 2026 05:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRO5GDUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC48E1F00936;
	Tue, 15 Dec 2026 05:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312547;
	bh=pqGPX5n4CEmQYYuLiF8qg3Z3hgS6iyQBDMUSL6A7Xaw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KRO5GDUFAdvf0SwfMO0rNvmwMF1mwcHOhmxQKCeche84R3rtV4q+UVt6IvIm2/U7l
	 4Dkm7vpYl6lnKyFtkNc8grlo7XYW7a+VuaW9eLwMNb/YjWMLA6DyX3dQ5NhCaicb7s
	 KXM8mk66E36MIcyHPqV4VmtGWLEMGjdijjOMMmSzC1hlopbz7CgdNUebtntoioP/d2
	 F4bnnVpGtDRJrCMAaovfmoncGHVX4P7N2MK109fFJ8YSBkVYcgPO3aqmm9WYopsGKE
	 VpP1s96K+BfM70DX4LaAcMISq8eZmPF5lOe23/9DXA1rA/CPJmWRYo/vO4Kv8HKJH7
	 R69Yql/7K9pfQ==
Message-ID: <f383261e-7656-4bb9-8c22-9f9c5dcec3d3@kernel.org>
Date: Tue, 15 Dec 2026 14:29:05 +0900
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
Subject: Re: [PATCH] ata: annotate ports member of struct ata_host with
 __counted_by()
To: Dmitry Antipov <dmantipov@yandex.ru>, Niklas Cassel <cassel@kernel.org>,
 Kees Cook <kees@kernel.org>
Cc: linux-ide@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261211144711.503834-1-dmantipov@yandex.ru>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211144711.503834-1-dmantipov@yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 23:47, Dmitry Antipov wrote:
> Annotate flexible array member of 'struct ata_host' with '__counted_by()'
> attribute to improve array bounds checking when CONFIG_UBSAN_BOUNDS is
> enabled, and adjust ata_host_alloc() to use convenient kzalloc_flex().
> 
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>

Applied to for-7.5. Thanks!


-- 
Damien Le Moal
Western Digital Research
