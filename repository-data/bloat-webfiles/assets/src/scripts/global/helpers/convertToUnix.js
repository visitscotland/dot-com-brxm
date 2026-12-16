export default function convertToUnix(dateString) {
    const parts = dateString.split('/');
    const [day, month, year] = parts;
    const hour = 13;
    const date = new Date(year, month - 1, day, hour);
    const timestamp = Math.floor(date.getTime()) / 1000;
    return Number(timestamp);
}
/**
 * The CMS accepts date formats via a freetype field (!)
 * so this function cannot accommodate the range of possible parts orders or separator symbols.
 * Therefore it only handles dd/MM/yyyy
 */
