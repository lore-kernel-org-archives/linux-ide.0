Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926286;
	b=ummHI4q8C2UAmpw4Gre8XFfqNW/cIkyMIt4FkBMu/Y6hpjphKALAxGa0b7m2kixcHg/K
	 z7Lfa7bNekgiGmoJowFJETRQfaD1inq+AvyKoaQtgti1/oQ7czPCJwGCpXTsTti1IP+p4
	 xlAfMRYtd3h9UZSvOBCuR9UIR2DLpTiPqQN3/giXUj9fiGXkS2I6TJ9ZnD3FNp8cmSVLa
	 2hHrNS8ap9YkYs3v6AA9JFxqMec88McWlk46lKaoo96UNJ/xbF09dKoyvurWZw8juk6ku
	 jMTFzf6RMwM1GF96QG/UZbjG5sy0ht0J6vduHt6zot6oZGs4chUNoFeyqFU2GGOBrrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926286;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1t5rmwEBcbrVrW31IZyRE3SuLfov22fpj18sAgenOoE=;
	b=NhOovqed9GnwQzsHdZUPi14XbigSjxydHagy0+FvmdT9otyEXX/sBH/Tr95r1g5grHM4
	 kbBWHoOskri7ih9cTpWmFDQpoUEb4mm4SB03s3VYSc89JSh+PrSi3YyXSMQ+BfYJ7VQJn
	 h0z/qcS8/b7EXNmbng52k2+i2lXsy2m8MFaVF2hGQ9MXAQpxzM4xFPhbnwl7+OF8SAc+7
	 2aensrIuH1jcgCzlqU2WKKuM8ez3ihPT7q6bsYfwM5K9oGdpWVhCq6XMxa/eRb3WB6G3s
	 Fosg15kmXgL/7+1bjXt3ZxI5YK4XDuljOoKuImOAaLQ4Gr6n1Z73eL+fMfI6qH5r/zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZgrI9D2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBE8606A31A;
	Tue, 22 Dec 2026 07:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZgrI9D2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 780C31F000D9;
	Tue, 22 Dec 2026 07:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926286;
	bh=1t5rmwEBcbrVrW31IZyRE3SuLfov22fpj18sAgenOoE=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=SZgrI9D27bT4iR1TZMyi3nJc+HF0trJw0hgrGiEENg0S7R2fd4712pADir1XbueAw
	 gXiRYOC0J5oUoVwG0m0CM842pdBRt/x8GShsr6jtQ3pqt+KPZLc04rToiBbjaLcnNj
	 LiUEP/DXoWurlg5K9h0KcZM5DMyFGS2KR4vqJ8U8oVKgoNWQGtwTCFEWAyhDK+pyMT
	 zRpe2xrxiCL3h/vkaXtoXABLCaIHLV3C+F1LrN1SZ6xi04wfO/JDWOds+JSbpPjHlP
	 pR22BSKQM1TZahQ87gnVkSJT4YVpbBgdau4ejnAH/jtLn3nEc3MGOyOMC6/9yTglbj
	 ybiAVdhaNayNg==
Message-ID: <c6c9a947-9190-4299-b11f-0dd00bc3ef79@kernel.org>
Date: Tue, 22 Dec 2026 16:58:00 +0900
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
From: Damien Le Moal <dlemoal@kernel.org>
To: Lee Jones <lee@kernel.org>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Niklas Cassel <cassel@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Francesco Virlinzi <francesco.virlinzi@st.com>,
 Alexandre Torgue <alexandre.torgue@st.com>, Tejun Heo <tj@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-ide@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216155845.2474435-1-lee@kernel.org>
 <5466e918-70d5-4247-b95c-3272e3823dc3@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <5466e918-70d5-4247-b95c-3272e3823dc3@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 16:57, Damien Le Moal wrote:
> On 12/17/26 00:58, Lee Jones wrote:
>> In st_ahci_suspend(), if st_ahci_assert_pwrdwn() fails after
>> ahci_platform_suspend_host() succeeds, the error is returned without
>> deasserting the power-down reset control or resuming the host.  Because
>> syscfg_reset_program_hw() writes the power-down bit before polling the
>> acknowledge bit and does not clear it on timeout, resuming the host
>> without deasserting drv_data->pwr would leave the controller powered
>> down and unusable.
>>
>> Deassert drv_data->pwr before returning when st_ahci_assert_pwrdwn()
>> fails.  If deassertion succeeds, reconfigure the OOB register (as
>> st_ahci_resume() does) and call ahci_platform_resume_host(); if
>> deassertion fails, log the error and return without accessing MMIO on
>> a powered-down controller.
>>
>> Fixes: 761a8c2765df ("ahci: st: Invoke AHCI Platform Suspend/Resume")
>> Closes: https://sashiko.dev/#/bug/linux-56256f75-315b-4a3b-a3e8-41382524c28d
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Lee Jones <lee@kernel.org>
> 
> Applied to for-7.5-fixes. Thanks!

My bad. I replied to the wrong email. This one is not applied yet.

-- 
Damien Le Moal
Western Digital Research
