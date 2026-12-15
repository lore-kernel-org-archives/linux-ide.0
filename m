Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312870;
	b=oExWU3sS+l3ks+hPyo/r1vzKuCun++YLRj1UbK0Hj86f4WljjJaTu9HFsrIYsb3AHBoV
	 1CR7HVIrt2ImasKPcpd/96A1Uye2TVIhr1edy9jsXl4P15A8d/2u1SLmUY4oJGkjI/qTb
	 7lQF55q12pghu+G+P60zLLTVJzkZOpRClPyN6z3pc7rQsgsOVkDCDadiDoIak9N+IsJXZ
	 Tu80h5I6+eBT03Qscc2XOsEscOx2Jd1/Mnz0zaVBsC30KZrAJch2jBCt9etVXvcu6hQZN
	 qLYPzZdjD4Ddfo5Ao5pkqkX/EKU0qYhgl50foHg7xAVwFks7EH5+UNdrTlf/ZWNANIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312870;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AR10iomPaTv+D0Ssj5Q2CVRCKiki6X9ODC9ESM0EDBo=;
	b=N4A7BaOVe0Qmne8HN2tYFP+L1bzD5ZXIDsXsjzN3PFhUfj9FZtPvJwA7cXd61potUrEZ
	 98P0aY2otntCEDNhUeyP2AcUCWAoL8EXY58VeW9gheWKDvO0QdvbgfSyZnGBceAf0txN/
	 6pXL75j6mdxyH4goW0HPTGpCfw7L0Pxz+aA+yKjHAypBUgqlfoAqzMc7JoM9hQMeEgm00
	 Jo6DpA3FgN8BAYoDhKvrP8FxiMhI5KGAt78SIVSPAwpWGl8pbkcQ3GlhI7ENXwPSBlK7C
	 mLE1wzFa5kKiu5GxrEIE5bnOaKdCe05Y4+qgC6V7fms87SDHFPmf7+kAs5LuDsVNFEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtKQSkqq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8701606A31D;
	Tue, 15 Dec 2026 05:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtKQSkqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDB681F01564;
	Tue, 15 Dec 2026 05:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312870;
	bh=AR10iomPaTv+D0Ssj5Q2CVRCKiki6X9ODC9ESM0EDBo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gtKQSkqqe0wzu9sofirYj4a702E2pdDQiDdlS6+th/ulh4188//7+seS5QEInT1C6
	 2tmh4QsuNepuZ1p9GaWRhDCI4MP674thpTAOB9HUPzoph7MD6f0fTTWQPJ+NRagxkH
	 y9cSMrn2qkB/x+TeOBsluUonHXV/GFFtL+MVX72xE1EolpHqAy2kcQkS1KdVSdUg8U
	 xz8Tb3XfbR2tJBehMLftB/D59eY+4Np10vXbVGkaopmRPDDorNNLfJpRhmzMS/yn+h
	 CmM7n4LIwvzemVaMuE8fkktpazqz4FyIAXeHKo9Tksvd+DxIkwPjmR9rN3bgkjxXWh
	 jehwjmkPKTKBQ==
Message-ID: <dc29e41f-48c1-4f07-ad96-0fbe57555644@kernel.org>
Date: Tue, 15 Dec 2026 14:34:26 +0900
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
Subject: Re: [PATCH 0/9] ata: Fix probe unwind, DMA, and lifecycle issues
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Grant R. Guenther" <grant@torque.net>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Alexandre Torgue <alexandre.torgue@st.com>, ATI Inc <hyu@ati.com>,
 Francesco Virlinzi <francesco.virlinzi@st.com>,
 Hannes Reinecke <hare@kernel.org>, Jeff Garzik <jgarzik@pobox.com>,
 Jens Axboe <axboe@kernel.dk>, linux-arm-kernel@lists.infradead.org,
 linux-ide@vger.kernel.org, Mans Rullgard <mans@mansr.com>,
 Mark Miesfeld <mmiesfeld@amcc.com>, Niklas Cassel <cassel@kernel.org>,
 Ondrej Zary <linux@zary.sk>, Patrice Chotard <patrice.chotard@foss.st.com>,
 Stefan Roese <sr@denx.de>, Tejun Heo <tj@kernel.org>,
 Viresh Kumar <vireshk@kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211114020.3542807-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 20:40, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series fixes nine probe-unwind, DMA-mapping, error-handling, and
> lifecycle bugs across libata and ATA controller drivers.

I applied 1 to 4, 6, 7 and 9 to for-7.5.
Patches 5 and 8 had comments from Sashiko that I think are valid and need to be
addressed. Thanks!

-- 
Damien Le Moal
Western Digital Research
