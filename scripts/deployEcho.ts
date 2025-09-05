import { toNano } from '@ton/core';
import { Echo } from '../build/Echo/Echo_Echo';
import { NetworkProvider } from '@ton/blueprint';

export async function run(provider: NetworkProvider) {
    const echo = provider.open(await Echo.fromInit());

    await echo.send(
        provider.sender(),
        {
            value: toNano('0.05'),
        },
        null,
    );

    await provider.waitForDeploy(echo.address);

    // run methods on `echo`
}
