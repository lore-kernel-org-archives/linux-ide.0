Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312310;
	b=zeSj+nx9CemHOeNIsqZFOfkEWafBrJUOHJn6/uOeJtZYhN18WEFKR5kkCQXti3+DI5hN
	 tU/GJF/qCIxmw7a6/piyVvTutSFk9q4oFDu5E89kw9VN4//E6AjCulBIwtSLz4qpLVMTu
	 pDQRXxkCy0na1lxa/5fn+JMTVrvyKw/iGwztMFoldEOpBvhZHHX0omGYhuwtT4yP9Np7j
	 8CzvUWQvkER0LizDA/sbYGejXcpxumKOPiJQUg9hvMz5sRlyby+zIiJV3BPsz5PJjWaKD
	 cmaL2BtRViT/4GIYe5KMSBTNFTcWm+NOR3Na88GDqqvrO5HhXBMTzIWGXZXS2y2BbNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312310;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oqp1LPDVZx6ycTb5rY7kT49xvwAWp9xHT9t8yFBoy8A=;
	b=Ur4DYPLbXemEp+VtXNjvxefwOJZg2VxnUhvohJuwROkpfhX41kIXV6gsZXVpsbtpjP6I
	 hdwhjl8zLvmSBijYXx5Ho31mPwuCcsWeiL4C9a2bcOi5tgqZEL+cYomPd2z4jetMebl+l
	 IpudcXgYHwR014savQl2JuYkRDZJG2I8sDtjjBB0evnUFjYIh/EQiMbPUNP+uu7/Vuy0v
	 JQ/gfK9CNcZqeCWwsCboQ5w0CSj19/8CxKgW9T2a0ohOhx2sMMIYh5cz/b4XLfKoL2CZf
	 S+1XCgo+eVkI+qdpkne5brnj+I7eIqce4t3fk7892NDljTQPX7b1cmKXwTWBR4eJeQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfobfzH8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F6B606A31D
	for <linux-ide@vger.kernel.org>; Tue, 15 Dec 2026 05:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfobfzH8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56ACE1F00936;
	Tue, 15 Dec 2026 05:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312309;
	bh=oqp1LPDVZx6ycTb5rY7kT49xvwAWp9xHT9t8yFBoy8A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hfobfzH8brTrhXVdQbYp+ej650VxD8JdwAoE77AzHF+aSjeH3t0mQbJtUbYQz/pcL
	 80k3hYVdg5ZcYnVU4MLICnBUra3ZBAbtynTJRDaUej+ArzQhTTmgK+RXWmsd5HQU7p
	 I7CYj+lHjbhuno8chY6g01zat2aaPqBHfBdKj9O3Jf2pkHziCSPlW8dRepaSr53Oi0
	 j5WVn81PT00hEE5xKfj+x1vEkLHBJPxthMAFLYjb+wsQLRMFHQY1yfvNrV7+9l4JqD
	 XJe23JvJ9wOWlIMKa8iAJTNnKi/pmp6cxS5WFp5bQ5lqtwqTbg6o3LeP/8tsIXHSQZ
	 poERqoXVNAhVg==
Message-ID: <30a69bde-3b25-4cc2-8571-c50137588210@kernel.org>
Date: Tue, 15 Dec 2026 14:25:07 +0900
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
Subject: Re: [PATCH next] ahci: Fix ahci_led_show() to actually return the
 status of all the leds
To: David Laight <david.laight.linux@gmail.com>
Cc: Niklas Cassel <cassel@kernel.org>, linux-ide@vger.kernel.org
References: <20261213113437.1425558-1-david.laight.linux@gmail.com>
 <d5850519-0d70-4482-8295-e5a14c1373eb@kernel.org>
 <20261214210300.3213fc30@pumpkin>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261214210300.3213fc30@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 06:03, David Laight wrote:
> On Mon, 14 Dec 2026 15:39:57 +0900
> Damien Le Moal <dlemoal@kernel.org> wrote:
> 
>> On 12/13/26 20:34, David Laight wrote:
>>> The code loops through the links and calls printf() for each.
>>> The return value is the total number of bytes written by all the printf()
>>> but they all write to the start of the buffer.
>>> Replace the printf() with sysfs_emit_at() so the full output is generated.
>>>
>>> If the output buffer isn't zeroed (I think it is in current kernels)
>>> then the read may leak random kernel memory following the first '\0'.  
>>
>> sysfs emit handles that.
> 
> My guess is that current kernels return a lot of trailing '\0'.
> But I didn't check older versions and I don't think I've a system
> to test it on.
> It was found by code inspection.
> (Fixing the build having changing to sysfs_emit(struct { char c;} *, ...).)
> 
>>> This has been broken since the code was added in 2008.
>>> Clearly unused! The output isn't even that useful, with multiple 'links'
>>> (whatever they are) you need the link number as well as the led value.
>>> Compare with the led_store() code which extracts the link number
>>> from high bites of the value (why isn't it "link:value" ??).  
>>
>> This is not describing anything related to the fix. So I will drop this when I
>> apply.
> 
> I should have moved that bit below the --- when I edited the commit email.
> 
>>
>> I will also address Sashiko comments about this commit message. No need to resend.
> 
> Two stupid typos - thanks.

Applied to for-7.5, with the tweaks mentioned previously. Thanks!

> 
>>
>> Thanks.
>>
> 


-- 
Damien Le Moal
Western Digital Research
